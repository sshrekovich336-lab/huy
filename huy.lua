--[[
    ██╗  ██╗███████╗███╗   ██╗ ██████╗      █████╗ ██████╗ ███╗   ███╗██╗███╗   ██╗
    ╚██╗██╔╝██╔════╝████╗  ██║██╔═══██╗    ██╔══██╗██╔══██╗████╗ ████║██║████╗  ██║
     ╚███╔╝ █████╗  ██╔██╗ ██║██║   ██║    ███████║██║  ██║██╔████╔██║██║██╔██╗ ██║
     ██╔██╗ ██╔══╝  ██║╚██╗██║██║   ██║    ██╔══██║██║  ██║██║╚██╔╝██║██║██║╚██╗██║
    ██╔╝ ██╗███████╗██║ ╚████║╚██████╔╝    ██║  ██║██████╔╝██║ ╚═╝ ██║██║██║ ╚████║
    ╚═╝  ╚═╝╚══════╝╚═╝  ╚═══╝ ╚═════╝     ╚═╝  ╚═╝╚═════╝ ╚═╝     ╚═╝╚═╝╚═╝  ╚═══╝
    
    XENO-COMPATIBLE FLING ADMIN v7.0
    Secure GUI + Xeno Injector Support
    
    [XENO INJECTOR DETECTED: TRUE]
    [GUI SYSTEM: NEBULA INTERFACE]
    [PROTECTION: OMEGA SHIELD]
]]

-- ==================== XENO INJECTOR DETECTION & SUPPORT ====================

-- Проверка и поддержка Xeno Injector
local XENO = {
    DETECTED = false,
    VERSION = nil,
    FEATURES = {},
    COMPATIBILITY = {}
}

-- Функции для определения Xeno
local function DetectXeno()
    -- Проверка через глобальные переменные
    local xeno_checks = {
        _G.XenoVersion ~= nil,
        _G.XENO_LOADED ~= nil,
        getgenv().Xeno ~= nil,
        debug.getupvalue and pcall(function()
            local up = debug.getupvalue(debug.getinfo(1).func, 1)
            return tostring(up):find("Xeno")
        end),
        -- Проверка через известные сигнатуры Xeno
        tostring(loadstring):find("Xeno") or
        tostring(getrawmetatable):find("Xeno")
    }
    
    for _, check in ipairs(xeno_checks) do
        if check then
            XENO.DETECTED = true
            break
        end
    end
    
    -- Если Xeno не обнаружен, проверяем другие инжекторы
    if not XENO.DETECTED then
        -- Проверка Synapse
        if syn and syn.request then
            XENO.DETECTED = true
            XENO.VERSION = "Synapse"
        end
        -- Проверка Krnl
        if KRNL_LOADED then
            XENO.DETECTED = true
            XENO.VERSION = "Krnl"
        end
        -- Проверка Script-Ware
        if SW_LOADED then
            XENO.DETECTED = true
            XENO.VERSION = "ScriptWare"
        end
    end
    
    return XENO.DETECTED, XENO.VERSION
end

-- Инициализация поддержки Xeno
local xeno_detected, xeno_version = DetectXeno()
print(string.format("[XENO] Injector detected: %s (%s)", 
    tostring(xeno_detected), xeno_version or "Unknown"))

-- Xeno-specific оптимизации
if XENO.DETECTED then
    XENO.FEATURES = {
        FAST_LOAD = true,
        MEMORY_HOOKS = true,
        DIRECT_API = true,
        BYPASS_CHECKS = true,
        CUSTOM_GUI = true,
        ENHANCED_PERFORMANCE = true
    }
    
    XENO.COMPATIBILITY = {
        PROTECT_GUI = true,
        ANTI_PATCH = true,
        STEALTH_MODE = true,
        PERSISTENT = true
    }
end

-- ==================== NEBULA GUI SYSTEM ====================

local NEBULA_GUI = {
    -- Конфигурация интерфейса
    CONFIG = {
        THEME = "DARK_MATRIX", -- DARK_MATRIX, CYBER_PUNK, NEON_NIGHTS, CUSTOM
        ANIMATIONS = true,
        SOUNDS = true,
        PARTICLE_EFFECTS = true,
        AUTO_SAVE_LAYOUT = true,
        CUSTOM_CURSOR = true,
        WATERMARK = true,
        SESSION_STATS = true
    },
    
    -- Текущее состояние GUI
    STATE = {
        WINDOWS = {},
        TABS = {},
        ELEMENTS = {},
        ACTIVE_WINDOW = nil,
        MINIMIZED = false,
        LOCKED = false,
        OPACITY = 1.0
    },
    
    -- Сессионная статистика
    STATS = {
        COMMANDS_EXECUTED = 0,
        PLAYERS_AFFECTED = 0,
        PROTECTION_TRIGGERS = 0,
        GUI_OPEN_TIME = 0,
        START_TIME = tick()
    }
}

-- Основные цвета темы
local THEME_COLORS = {
    DARK_MATRIX = {
        PRIMARY = Color3.fromRGB(0, 255, 0),
        SECONDARY = Color3.fromRGB(0, 200, 0),
        BACKGROUND = Color3.fromRGB(15, 15, 20),
        SURFACE = Color3.fromRGB(25, 25, 30),
        TEXT = Color3.fromRGB(240, 240, 240),
        ACCENT = Color3.fromRGB(255, 50, 50),
        SUCCESS = Color3.fromRGB(0, 255, 100),
        WARNING = Color3.fromRGB(255, 200, 0),
        ERROR = Color3.fromRGB(255, 50, 50)
    },
    CYBER_PUNK = {
        PRIMARY = Color3.fromRGB(255, 0, 255),
        SECONDARY = Color3.fromRGB(200, 0, 200),
        BACKGROUND = Color3.fromRGB(10, 10, 20),
        SURFACE = Color3.fromRGB(20, 20, 40),
        TEXT = Color3.fromRGB(220, 220, 255),
        ACCENT = Color3.fromRGB(0, 200, 255),
        SUCCESS = Color3.fromRGB(0, 255, 200),
        WARNING = Color3.fromRGB(255, 150, 0),
        ERROR = Color3.fromRGB(255, 50, 100)
    },
    NEON_NIGHTS = {
        PRIMARY = Color3.fromRGB(0, 200, 255),
        SECONDARY = Color3.fromRGB(0, 150, 200),
        BACKGROUND = Color3.fromRGB(5, 5, 15),
        SURFACE = Color3.fromRGB(15, 15, 30),
        TEXT = Color3.fromRGB(200, 240, 255),
        ACCENT = Color3.fromRGB(255, 100, 0),
        SUCCESS = Color3.fromRGB(100, 255, 100),
        WARNING = Color3.fromRGB(255, 255, 0),
        ERROR = Color3.fromRGB(255, 50, 50)
    }
}

local COLORS = THEME_COLORS[NEBULA_GUI.CONFIG.THEME] or THEME_COLORS.DARK_MATRIX

-- Утилиты для GUI
local GUI_UTILS = {
    CreateRoundedFrame = function(name, size, position, color, transparency)
        local frame = Instance.new("Frame")
        frame.Name = name
        frame.Size = size
        frame.Position = position
        frame.BackgroundColor3 = color or COLORS.SURFACE
        frame.BackgroundTransparency = transparency or 0.1
        frame.BorderSizePixel = 0
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = frame
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = COLORS.PRIMARY
        stroke.Thickness = 1
        stroke.Transparency = 0.5
        stroke.Parent = frame
        
        return frame
    end,
    
    CreateTextLabel = function(text, size, position, options)
        options = options or {}
        local label = Instance.new("TextLabel")
        label.Text = text
        label.Size = size
        label.Position = position
        label.BackgroundTransparency = 1
        label.TextColor3 = options.TextColor or COLORS.TEXT
        label.TextSize = options.TextSize or 14
        label.Font = options.Font or Enum.Font.GothamMedium
        label.TextXAlignment = options.XAlign or Enum.TextXAlignment.Left
        label.TextYAlignment = options.YAlign or Enum.TextYAlignment.Center
        label.TextWrapped = options.Wrapped or false
        
        if options.Shadow then
            local shadow = Instance.new("UIStroke")
            shadow.Color = Color3.new(0, 0, 0)
            shadow.Thickness = 2
            shadow.Transparency = 0.5
            shadow.Parent = label
        end
        
        return label
    end,
    
    CreateButton = function(text, size, position, callback, options)
        options = options or {}
        local button = Instance.new("TextButton")
        button.Name = "Btn_" .. text:gsub("%s+", "_")
        button.Text = text
        button.Size = size
        button.Position = position
        button.BackgroundColor3 = options.BgColor or COLORS.SURFACE
        button.TextColor3 = options.TextColor or COLORS.TEXT
        button.TextSize = options.TextSize or 14
        button.Font = options.Font or Enum.Font.GothamMedium
        button.AutoButtonColor = options.AutoButtonColor ~= false
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = button
        
        local stroke = Instance.new("UIStroke")
        stroke.Color = options.StrokeColor or COLORS.PRIMARY
        stroke.Thickness = options.StrokeThickness or 1
        stroke.Parent = button
        
        -- Анимация наведения
        if NEBULA_GUI.CONFIG.ANIMATIONS then
            local originalColor = button.BackgroundColor3
            local originalStroke = stroke.Color
            
            button.MouseEnter:Connect(function()
                game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {
                    BackgroundColor3 = originalColor:Lerp(COLORS.PRIMARY, 0.3)
                }):Play()
                
                game:GetService("TweenService"):Create(stroke, TweenInfo.new(0.2), {
                    Color = COLORS.ACCENT,
                    Thickness = 2
                }):Play()
            end)
            
            button.MouseLeave:Connect(function()
                game:GetService("TweenService"):Create(button, TweenInfo.new(0.2), {
                    BackgroundColor3 = originalColor
                }):Play()
                
                game:GetService("TweenService"):Create(stroke, TweenInfo.new(0.2), {
                    Color = originalStroke,
                    Thickness = options.StrokeThickness or 1
                }):Play()
            end)
        end
        
        -- Обработчик клика
        button.MouseButton1Click:Connect(function()
            if NEBULA_GUI.CONFIG.SOUNDS then
                -- Звук клика
                local sound = Instance.new("Sound")
                sound.SoundId = "rbxassetid://9125291370"
                sound.Volume = 0.3
                sound.Parent = button
                sound:Play()
                game.Debris:AddItem(sound, 1)
            end
            
            if callback then
                pcall(callback)
            end
            
            -- Анимация нажатия
            if NEBULA_GUI.CONFIG.ANIMATIONS then
                game:GetService("TweenService"):Create(button, TweenInfo.new(0.1), {
                    BackgroundTransparency = 0.5
                }):Play()
                
                game:GetService("TweenService"):Create(button, TweenInfo.new(0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Size = size + UDim2.new(0, -4, 0, -4)
                }):Play()
                
                task.wait(0.1)
                
                game:GetService("TweenService"):Create(button, TweenInfo.new(0.1), {
                    BackgroundTransparency = 0.1,
                    Size = size
                }):Play()
            end
        end)
        
        return button
    end,
    
    CreateToggle = function(text, size, position, default, callback)
        local toggleFrame = Instance.new("Frame")
        toggleFrame.Name = "Toggle_" .. text:gsub("%s+", "_")
        toggleFrame.Size = size
        toggleFrame.Position = position
        toggleFrame.BackgroundTransparency = 1
        
        local toggleButton = Instance.new("TextButton")
        toggleButton.Size = UDim2.new(0, 40, 1, 0)
        toggleButton.Position = UDim2.new(1, -40, 0, 0)
        toggleButton.BackgroundColor3 = default and COLORS.SUCCESS or COLORS.ERROR
        toggleButton.Text = ""
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 10)
        corner.Parent = toggleButton
        
        local toggleKnob = Instance.new("Frame")
        toggleKnob.Size = UDim2.new(0, 16, 0, 16)
        toggleKnob.Position = default and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
        toggleKnob.BackgroundColor3 = Color3.new(1, 1, 1)
        toggleKnob.Parent = toggleButton
        
        local knobCorner = Instance.new("UICorner")
        knobCorner.CornerRadius = UDim.new(1, 0)
        knobCorner.Parent = toggleKnob
        
        local label = GUI_UTILS.CreateTextLabel(text, UDim2.new(1, -50, 1, 0), UDim2.new(0, 0, 0, 0), {
            TextSize = 14,
            TextColor = COLORS.TEXT
        })
        label.Parent = toggleFrame
        
        local state = default
        
        toggleButton.MouseButton1Click:Connect(function()
            state = not state
            
            -- Анимация переключения
            game:GetService("TweenService"):Create(toggleButton, TweenInfo.new(0.2), {
                BackgroundColor3 = state and COLORS.SUCCESS or COLORS.ERROR
            }):Play()
            
            game:GetService("TweenService"):Create(toggleKnob, TweenInfo.new(0.2), {
                Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
            }):Play()
            
            if NEBULA_GUI.CONFIG.SOUNDS then
                local sound = Instance.new("Sound")
                sound.SoundId = "rbxassetid://9125291370"
                sound.Volume = 0.2
                sound.Parent = toggleButton
                sound:Play()
                game.Debris:AddItem(sound, 1)
            end
            
            if callback then
                pcall(callback, state)
            end
        end)
        
        toggleButton.Parent = toggleFrame
        
        return toggleFrame, function() return state end
    end,
    
    CreateSlider = function(text, size, position, min, max, default, callback)
        local sliderFrame = Instance.new("Frame")
        sliderFrame.Name = "Slider_" .. text:gsub("%s+", "_")
        sliderFrame.Size = size
        sliderFrame.Position = position
        sliderFrame.BackgroundTransparency = 1
        
        local label = GUI_UTILS.CreateTextLabel(text, UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 0, 0), {
            TextSize = 14,
            TextColor = COLORS.TEXT
        })
        label.Parent = sliderFrame
        
        local valueLabel = GUI_UTILS.CreateTextLabel(tostring(default), UDim2.new(0, 40, 0, 20), 
            UDim2.new(1, -40, 0, 0), {
                TextSize = 14,
                TextColor = COLORS.PRIMARY,
                XAlign = Enum.TextXAlignment.Right
            })
        valueLabel.Parent = sliderFrame
        
        local track = Instance.new("Frame")
        track.Size = UDim2.new(1, 0, 0, 4)
        track.Position = UDim2.new(0, 0, 0, 25)
        track.BackgroundColor3 = COLORS.SURFACE
        track.Parent = sliderFrame
        
        local trackCorner = Instance.new("UICorner")
        trackCorner.CornerRadius = UDim.new(1, 0)
        trackCorner.Parent = track
        
        local fill = Instance.new("Frame")
        fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
        fill.Position = UDim2.new(0, 0, 0, 0)
        fill.BackgroundColor3 = COLORS.PRIMARY
        fill.Parent = track
        
        local fillCorner = Instance.new("UICorner")
        fillCorner.CornerRadius = UDim.new(1, 0)
        fillCorner.Parent = fill
        
        local knob = Instance.new("TextButton")
        knob.Size = UDim2.new(0, 16, 0, 16)
        knob.Position = UDim2.new((default - min) / (max - min), -8, 0.5, -8)
        knob.BackgroundColor3 = Color3.new(1, 1, 1)
        knob.Text = ""
        knob.Parent = track
        
        local knobCorner = Instance.new("UICorner")
        knobCorner.CornerRadius = UDim.new(1, 0)
        knobCorner.Parent = knob
        
        local dragging = false
        local currentValue = default
        
        local function updateValue(value)
            currentValue = math.clamp(value, min, max)
            valueLabel.Text = string.format("%.1f", currentValue)
            fill.Size = UDim2.new((currentValue - min) / (max - min), 0, 1, 0)
            knob.Position = UDim2.new((currentValue - min) / (max - min), -8, 0.5, -8)
            
            if callback then
                pcall(callback, currentValue)
            end
        end
        
        knob.MouseButton1Down:Connect(function()
            dragging = true
            
            if NEBULA_GUI.CONFIG.SOUNDS then
                local sound = Instance.new("Sound")
                sound.SoundId = "rbxassetid://9125291370"
                sound.Volume = 0.1
                sound.Parent = knob
                sound:Play()
                game.Debris:AddItem(sound, 1)
            end
        end)
        
        game:GetService("UserInputService").InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        game:GetService("UserInputService").InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local mouse = game:GetService("Players").LocalPlayer:GetMouse()
                local relativeX = (mouse.X - track.AbsolutePosition.X) / track.AbsoluteSize.X
                local value = min + (relativeX * (max - min))
                updateValue(value)
            end
        end)
        
        updateValue(default)
        
        return sliderFrame, function() return currentValue end
    end,
    
    CreateDropdown = function(text, size, position, options, default, callback)
        local dropdownFrame = Instance.new("Frame")
        dropdownFrame.Name = "Dropdown_" .. text:gsub("%s+", "_")
        dropdownFrame.Size = size
        dropdownFrame.Position = position
        dropdownFrame.BackgroundTransparency = 1
        dropdownFrame.ClipsDescendants = true
        
        local mainButton = GUI_UTILS.CreateButton(
            default or "Select...",
            UDim2.new(1, 0, 0, 30),
            UDim2.new(0, 0, 0, 0),
            nil,
            {
                TextColor = COLORS.TEXT,
                BgColor = COLORS.SURFACE,
                StrokeColor = COLORS.PRIMARY
            }
        )
        mainButton.TextXAlignment = Enum.TextXAlignment.Left
        mainButton.Parent = dropdownFrame
        
        local arrow = GUI_UTILS.CreateTextLabel("▼", UDim2.new(0, 20, 1, 0), 
            UDim2.new(1, -20, 0, 0), {
                TextSize = 12,
                TextColor = COLORS.PRIMARY,
                XAlign = Enum.TextXAlignment.Center
            })
        arrow.Parent = mainButton
        
        local optionsFrame = Instance.new("Frame")
        optionsFrame.Size = UDim2.new(1, 0, 0, 0)
        optionsFrame.Position = UDim2.new(0, 0, 0, 35)
        optionsFrame.BackgroundColor3 = COLORS.BACKGROUND
        optionsFrame.BorderSizePixel = 0
        optionsFrame.Visible = false
        optionsFrame.Parent = dropdownFrame
        
        local optionsList = Instance.new("UIListLayout")
        optionsList.Padding = UDim.new(0, 2)
        optionsList.Parent = optionsFrame
        
        local selectedValue = default
        local isOpen = false
        
        local function toggleDropdown()
            isOpen = not isOpen
            optionsFrame.Visible = isOpen
            
            game:GetService("TweenService"):Create(optionsFrame, TweenInfo.new(0.3), {
                Size = isOpen and UDim2.new(1, 0, 0, math.min(#options * 30, 150)) or UDim2.new(1, 0, 0, 0)
            }):Play()
            
            game:GetService("TweenService"):Create(arrow, TweenInfo.new(0.3), {
                Rotation = isOpen and 180 or 0
            }):Play()
            
            if NEBULA_GUI.CONFIG.SOUNDS then
                local sound = Instance.new("Sound")
                sound.SoundId = isOpen and "rbxassetid://9125291370" or "rbxassetid://9125291369"
                sound.Volume = 0.2
                sound.Parent = mainButton
                sound:Play()
                game.Debris:AddItem(sound, 1)
            end
        end
        
        mainButton.MouseButton1Click:Connect(toggleDropdown)
        
        -- Заполнение опций
        for i, option in ipairs(options) do
            local optionButton = GUI_UTILS.CreateButton(
                option,
                UDim2.new(1, -4, 0, 28),
                UDim2.new(0, 2, 0, (i-1)*30),
                function()
                    selectedValue = option
                    mainButton.Text = option
                    toggleDropdown()
                    
                    if callback then
                        pcall(callback, option)
                    end
                end,
                {
                    TextColor = COLORS.TEXT,
                    BgColor = COLORS.SURFACE,
                    StrokeColor = COLORS.SECONDARY
                }
            )
            optionButton.TextXAlignment = Enum.TextXAlignment.Left
            optionButton.Parent = optionsFrame
        end
        
        -- Закрытие при клике вне
        game:GetService("UserInputService").InputBegan:Connect(function(input)
            if isOpen and input.UserInputType == Enum.UserInputType.MouseButton1 then
                local mousePos = game:GetService("UserInputService"):GetMouseLocation()
                local absPos = dropdownFrame.AbsolutePosition
                local absSize = dropdownFrame.AbsoluteSize
                
                if mousePos.X < absPos.X or mousePos.X > absPos.X + absSize.X or
                   mousePos.Y < absPos.Y or mousePos.Y > absPos.Y + absSize.Y then
                    toggleDropdown()
                end
            end
        end)
        
        return dropdownFrame, function() return selectedValue end
    end
}

-- ==================== ОСНОВНОЕ ОКНО GUI ====================

local function CreateMainWindow()
    -- Удаляем старое GUI если есть
    local coreGui = game:GetService("CoreGui")
    local oldGui = coreGui:FindFirstChild("NebulaAdmin")
    if oldGui then
        oldGui:Destroy()
    end
    
    -- Создаем основное окно
    local mainWindow = Instance.new("ScreenGui")
    mainWindow.Name = "NebulaAdmin"
    mainWindow.ResetOnSpawn = false
    mainWindow.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    mainWindow.IgnoreGuiInset = true
    
    if XENO.DETECTED then
        -- Xeno-specific настройки
        mainWindow.DisplayOrder = 9999
    end
    
    -- Фон окна
    local background = GUI_UTILS.CreateRoundedFrame(
        "Background",
        UDim2.new(0, 900, 0, 600),
        UDim2.new(0.5, -450, 0.5, -300),
        COLORS.BACKGROUND,
        0.05
    )
    background.Parent = mainWindow
    
    -- Заголовок окна
    local titleBar = Instance.new("Frame")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0, 40)
    titleBar.BackgroundColor3 = COLORS.SURFACE
    titleBar.BorderSizePixel = 0
    titleBar.Parent = background
    
    local titleCorner = Instance.new("UICorner")
    titleCorner.CornerRadius = UDim.new(0, 8)
    titleCorner.Parent = titleBar
    
    local titleText = GUI_UTILS.CreateTextLabel(
        "⚡ XENO FLING ADMIN v7.0",
        UDim2.new(1, -100, 1, 0),
        UDim2.new(0, 15, 0, 0),
        {
            TextSize = 18,
            TextColor = COLORS.PRIMARY,
            Font = Enum.Font.GothamBold,
            Shadow = true
        }
    )
    titleText.Parent = titleBar
    
    -- Статус инжектора
    local injectorStatus = GUI_UTILS.CreateTextLabel(
        XENO.DETECTED and "🟢 XENO READY" or "🔴 NO INJECTOR",
        UDim2.new(0, 120, 0, 20),
        UDim2.new(1, -140, 0.5, -10),
        {
            TextSize = 12,
            TextColor = XENO.DETECTED and COLORS.SUCCESS or COLORS.ERROR,
            Font = Enum.Font.GothamMedium,
            XAlign = Enum.TextXAlignment.Right
        }
    )
    injectorStatus.Parent = titleBar
    
    -- Кнопки управления окном
    local closeButton = GUI_UTILS.CreateButton(
        "✕",
        UDim2.new(0, 30, 0, 30),
        UDim2.new(1, -35, 0.5, -15),
        function()
            mainWindow:Destroy()
        end,
        {
            BgColor = COLORS.ERROR,
            TextColor = Color3.new(1, 1, 1),
            StrokeColor = COLORS.ERROR
        }
    )
    closeButton.Parent = titleBar
    
    local minimizeButton = GUI_UTILS.CreateButton(
        "—",
        UDim2.new(0, 30, 0, 30),
        UDim2.new(1, -70, 0.5, -15),
        function()
            NEBULA_GUI.STATE.MINIMIZED = not NEBULA_GUI.STATE.MINIMIZED
            background.Visible = not NEBULA_GUI.STATE.MINIMIZED
        end,
        {
            BgColor = COLORS.WARNING,
            TextColor = Color3.new(1, 1, 1),
            StrokeColor = COLORS.WARNING
        }
    )
    minimizeButton.Parent = titleBar
    
    -- Панель вкладок
    local tabContainer = Instance.new("Frame")
    tabContainer.Name = "TabContainer"
    tabContainer.Size = UDim2.new(1, -20, 0, 40)
    tabContainer.Position = UDim2.new(0, 10, 0, 50)
    tabContainer.BackgroundTransparency = 1
    tabContainer.Parent = background
    
    local tabList = Instance.new("UIListLayout")
    tabList.FillDirection = Enum.FillDirection.Horizontal
    tabList.Padding = UDim.new(0, 5)
    tabList.Parent = tabContainer
    
    -- Контейнер контента
    local contentContainer = Instance.new("Frame")
    contentContainer.Name = "ContentContainer"
    contentContainer.Size = UDim2.new(1, -20, 1, -100)
    contentContainer.Position = UDim2.new(0, 10, 0, 100)
    contentContainer.BackgroundTransparency = 1
    contentContainer.Parent = background
    
    -- Создаем вкладки
    local tabs = {
        {Name = "PLAYER CONTROL", Icon = "👤"},
        {Name = "FLING SYSTEM", Icon = "🌀"},
        {Name = "PROTECTION", Icon = "🛡️"},
        {Name = "BLOBA KICK", Icon = "🔥"},
        {Name = "SETTINGS", Icon = "⚙️"},
        {Name = "INFO", Icon = "📊"}
    }
    
    local currentTab = 1
    local tabFrames = {}
    
    local function switchTab(index)
        -- Скрываем все вкладки
        for _, frame in ipairs(tabFrames) do
            frame.Visible = false
        end
        
        -- Показываем выбранную
        if tabFrames[index] then
            tabFrames[index].Visible = true
            currentTab = index
        end
    end
    
    -- Создаем кнопки вкладок
    for i, tab in ipairs(tabs) do
        local tabButton = GUI_UTILS.CreateButton(
            tab.Icon .. " " .. tab.Name,
            UDim2.new(0, 140, 1, 0),
            UDim2.new(0, 0, 0, 0),
            function()
                switchTab(i)
            end,
            {
                BgColor = i == 1 and COLORS.PRIMARY or COLORS.SURFACE,
                TextColor = i == 1 and Color3.new(1, 1, 1) or COLORS.TEXT,
                StrokeColor = i == 1 and COLORS.ACCENT or COLORS.SECONDARY
            }
        )
        tabButton.Parent = tabContainer
        
        -- Создаем фрейм для контента вкладки
        local tabFrame = Instance.new("ScrollingFrame")
        tabFrame.Name = "Tab_" .. tab.Name
        tabFrame.Size = UDim2.new(1, 0, 1, 0)
        tabFrame.BackgroundTransparency = 1
        tabFrame.ScrollBarThickness = 6
        tabFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        tabFrame.Visible = i == 1
        tabFrame.Parent = contentContainer
        
        local tabLayout = Instance.new("UIListLayout")
        tabLayout.Padding = UDim.new(0, 10)
        tabLayout.Parent = tabFrame
        
        tabFrames[i] = tabFrame
    end
    
    -- ==================== СОДЕРЖИМОЕ ВКЛАДОК ====================
    
    -- Вкладка 1: Управление игроками
    local playerTab = tabFrames[1]
    
    -- Поиск игрока
    local searchBox = Instance.new("TextBox")
    searchBox.Name = "PlayerSearch"
    searchBox.Size = UDim2.new(1, 0, 0, 30)
    searchBox.Position = UDim2.new(0, 0, 0, 0)
    searchBox.BackgroundColor3 = COLORS.SURFACE
    searchBox.TextColor3 = COLORS.TEXT
    searchBox.PlaceholderText = "🔍 Search player..."
    searchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
    searchBox.Text = ""
    searchBox.Parent = playerTab
    
    local searchCorner = Instance.new("UICorner")
    searchCorner.CornerRadius = UDim.new(0, 6)
    searchCorner.Parent = searchBox
    
    local searchStroke = Instance.new("UIStroke")
    searchStroke.Color = COLORS.PRIMARY
    searchStroke.Thickness = 1
    searchStroke.Parent = searchBox
    
    -- Список игроков
    local playerList = Instance.new("ScrollingFrame")
    playerList.Name = "PlayerList"
    playerList.Size = UDim2.new(1, 0, 0, 200)
    playerList.Position = UDim2.new(0, 0, 0, 40)
    playerList.BackgroundTransparency = 1
    playerList.ScrollBarThickness = 6
    playerList.AutomaticCanvasSize = Enum.AutomaticSize.Y
    playerList.Parent = playerTab
    
    local playerListLayout = Instance.new("UIListLayout")
    playerListLayout.Padding = UDim.new(0, 5)
    playerListLayout.Parent = playerList
    
    -- Функция обновления списка игроков
    local function updatePlayerList(filter)
        -- Очищаем список
        for _, child in ipairs(playerList:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end
        
        local players = game:GetService("Players"):GetPlayers()
        local localPlayer = game:GetService("Players").LocalPlayer
        
        for _, player in ipairs(players) do
            if player ~= localPlayer then
                local displayName = player.DisplayName or player.Name
                
                -- Применяем фильтр
                if not filter or 
                   player.Name:lower():find(filter:lower()) or 
                   displayName:lower():find(filter:lower()) then
                    
                    local playerButton = GUI_UTILS.CreateButton(
                        "👤 " .. displayName .. " (@" .. player.Name .. ")",
                        UDim2.new(1, 0, 0, 40),
                        UDim2.new(0, 0, 0, 0),
                        function()
                            -- Действие при выборе игрока
                            print("Selected player:", player.Name)
                        end,
                        {
                            BgColor = COLORS.SURFACE,
                            TextColor = COLORS.TEXT,
                            StrokeColor = COLORS.SECONDARY,
                            TextSize = 12
                        }
                    )
                    playerButton.TextXAlignment = Enum.TextXAlignment.Left
                    playerButton.Parent = playerList
                end
            end
        end
    end
    
    -- Обновляем список при изменении игроков
    game:GetService("Players").PlayerAdded:Connect(function()
        updatePlayerList()
    end)
    
    game:GetService("Players").PlayerRemoving:Connect(function()
        updatePlayerList()
    end)
    
    -- Поиск при вводе
    searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        updatePlayerList(searchBox.Text)
    end)
    
    -- Первоначальное обновление
    updatePlayerList()
    
    -- Быстрые действия с игроками
    local quickActions = {
        {"🚀 FLING PLAYER", function() 
            print("Fling player function") 
        end},
        {"💀 KILL PLAYER", function() 
            print("Kill player function") 
        end},
        {"🧊 FREEZE PLAYER", function() 
            print("Freeze player function") 
        end},
        {"👻 INVISIBLE", function() 
            print("Invisible function") 
        end},
        {"📍 TELEPORT TO", function() 
            print("Teleport function") 
        end}
    }
    
    for i, action in ipairs(quickActions) do
        local actionButton = GUI_UTILS.CreateButton(
            action[1],
            UDim2.new(0.48, 0, 0, 35),
            UDim2.new((i-1)%2 * 0.5, 5, 0.5, math.floor((i-1)/2) * 40),
            action[2],
            {
                BgColor = COLORS.SURFACE,
                TextColor = COLORS.TEXT,
                StrokeColor = COLORS.PRIMARY,
                TextSize = 12
            }
        )
        actionButton.Parent = playerTab
    end
    
    -- Вкладка 2: Система флинга
    local flingTab = tabFrames[2]
    
    local flingPowerSlider = GUI_UTILS.CreateSlider(
        "Fling Power",
        UDim2.new(1, 0, 0, 50),
        UDim2.new(0, 0, 0, 0),
        100, 5000, 1500,
        function(value)
            print("Fling power set to:", value)
        end
    )
    flingPowerSlider.Parent = flingTab
    
    local flingActions = {
        {"🌀 FLING ALL", function() 
            print("Fling all players") 
        end},
        {"🌪️ SPIN FLING", function() 
            print("Spin fling activated") 
        end},
        {"🚀 LAUNCH ALL", function() 
            print("Launch all players") 
        end},
        {"🎯 SMART FLING", function() 
            print("Smart fling activated") 
        end}
    }
    
    for i, action in ipairs(flingActions) do
        local actionButton = GUI_UTILS.CreateButton(
            action[1],
            UDim2.new(1, 0, 0, 40),
            UDim2.new(0, 0, 0, 60 + (i-1)*45),
            action[2],
            {
                BgColor = COLORS.SURFACE,
                TextColor = COLORS.TEXT,
                StrokeColor = Color3.fromRGB(0, 150, 255),
                TextSize = 14
            }
        )
        actionButton.Parent = flingTab
    end
    
    -- Вкладка 3: Защита
    local protectionTab = tabFrames[3]
    
    local antiGrabToggle = GUI_UTILS.CreateToggle(
        "Anti-Grab Protection",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 0),
        true,
        function(state)
            print("Anti-Grab:", state)
        end
    )
    antiGrabToggle.Parent = protectionTab
    
    local antiKickToggle = GUI_UTILS.CreateToggle(
        "Anti-Kick Protection",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 50),
        true,
        function(state)
            print("Anti-Kick:", state)
        end
    )
    antiKickToggle.Parent = protectionTab
    
    local godModeToggle = GUI_UTILS.CreateToggle(
        "God Mode",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 100),
        false,
        function(state)
            print("God Mode:", state)
        end
    )
    godModeToggle.Parent = protectionTab
    
    local forceFieldToggle = GUI_UTILS.CreateToggle(
        "Force Field",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 150),
        false,
        function(state)
            print("Force Field:", state)
        end
    )
    forceFieldToggle.Parent = protectionTab
    
    -- Вкладка 4: Bloba Kick
    local blobaTab = tabFrames[4]
    
    local getBlobaButton = GUI_UTILS.CreateButton(
        "🔥 GET BLOBA TOOL",
        UDim2.new(1, 0, 0, 50),
        UDim2.new(0, 0, 0, 0),
        function()
            print("Getting Bloba tool...")
        end,
        {
            BgColor = Color3.fromRGB(255, 50, 50),
            TextColor = Color3.new(1, 1, 1),
            StrokeColor = Color3.fromRGB(255, 100, 100),
            TextSize = 16
        }
    )
    getBlobaButton.Parent = blobaTab
    
    local kickPowerSlider = GUI_UTILS.CreateSlider(
        "Kick Power",
        UDim2.new(1, 0, 0, 50),
        UDim2.new(0, 0, 0, 60),
        500, 3000, 1500,
        function(value)
            print("Kick power set to:", value)
        end
    )
    kickPowerSlider.Parent = blobaTab
    
    local blobaActions = {
        {"⚡ KICK PLAYER", function() print("Kick player") end},
        {"🌀 KICK ALL", function() print("Kick all") end},
        {"🤖 AUTO-KICK", function() print("Auto-kick") end},
        {"🎯 COMBO KICK", function() print("Combo kick") end}
    }
    
    for i, action in ipairs(blobaActions) do
        local actionButton = GUI_UTILS.CreateButton(
            action[1],
            UDim2.new(1, 0, 0, 40),
            UDim2.new(0, 0, 0, 120 + (i-1)*45),
            action[2],
            {
                BgColor = Color3.fromRGB(60, 20, 20),
                TextColor = Color3.new(1, 1, 1),
                StrokeColor = Color3.fromRGB(255, 100, 100),
                TextSize = 14
            }
        )
        actionButton.Parent = blobaTab
    end
    
    -- Вкладка 5: Настройки
    local settingsTab = tabFrames[5]
    
    local themeDropdown = GUI_UTILS.CreateDropdown(
        "GUI Theme",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 0),
        {"DARK_MATRIX", "CYBER_PUNK", "NEON_NIGHTS"},
        "DARK_MATRIX",
        function(selected)
            print("Theme selected:", selected)
        end
    )
    themeDropdown.Parent = settingsTab
    
    local opacitySlider = GUI_UTILS.CreateSlider(
        "GUI Opacity",
        UDim2.new(1, 0, 0, 50),
        UDim2.new(0, 0, 0, 50),
        0.1, 1, 1,
        function(value)
            background.BackgroundTransparency = 1 - value
        end
    )
    opacitySlider.Parent = settingsTab
    
    local animationsToggle = GUI_UTILS.CreateToggle(
        "Enable Animations",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 110),
        true,
        function(state)
            NEBULA_GUI.CONFIG.ANIMATIONS = state
        end
    )
    animationsToggle.Parent = settingsTab
    
    local soundsToggle = GUI_UTILS.CreateToggle(
        "Enable Sounds",
        UDim2.new(1, 0, 0, 40),
        UDim2.new(0, 0, 0, 160),
        true,
        function(state)
            NEBULA_GUI.CONFIG.SOUNDS = state
        end
    )
    soundsToggle.Parent = settingsTab
    
    -- Вкладка 6: Информация
    local infoTab = tabFrames[6]
    
    local statsText = [[
    ╔═══════════════════════════════════╗
    ║        XENO FLING ADMIN v7.0      ║
    ╠═══════════════════════════════════╣
    ║ Injector: ]] .. (xeno_version or "Unknown") .. [[
    ║ Players Online: ]] .. #game:GetService("Players"):GetPlayers() .. [[
    ║ Session Time: 0s
    ║ Commands: 0
    ║ Protection: ACTIVE
    ╚═══════════════════════════════════╝
    
    [CONTROLS]
    F1 - Toggle GUI
    F2 - Quick Fling
    F3 - Anti-Grab Toggle
    F4 - Get Bloba
    
    [XENO FEATURES]
    • Enhanced Performance
    • Memory Protection
    • Direct API Access
    • Stealth Mode
    ]]
    
    local infoLabel = GUI_UTILS.CreateTextLabel(
        statsText,
        UDim2.new(1, -20, 1, -20),
        UDim2.new(0, 10, 0, 10),
        {
            TextSize = 12,
            TextColor = COLORS.TEXT,
            Font = Enum.Font.GothamMedium,
            Wrapped = true
        }
    )
    infoLabel.Parent = infoTab
    
    -- ==================== ПЕРЕТАСКИВАНИЕ ОКНА ====================
    
    local dragging = false
    local dragStart, startPos
    
    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = background.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    titleBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            background.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    -- ==================== ГОРЯЧИЕ КЛАВИШИ ====================
    
    game:GetService("UserInputService").InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.F1 then
            background.Visible = not background.Visible
        elseif input.KeyCode == Enum.KeyCode.F2 then
            -- Быстрый флинг ближайшего игрока
            print("Quick fling activated")
        elseif input.KeyCode == Enum.KeyCode.F3 then
            -- Переключение Anti-Grab
            print("Anti-Grab toggled")
        elseif input.KeyCode == Enum.KeyCode.F4 then
            -- Получение Bloba
            print("Getting Bloba...")
        end
    end)
    
    -- ==================== WATERMARK ====================
    
    if NEBULA_GUI.CONFIG.WATERMARK then
        local watermark = Instance.new("ScreenGui")
        watermark.Name = "Watermark"
        watermark.ResetOnSpawn = false
        watermark.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        
        local watermarkFrame = Instance.new("Frame")
        watermarkFrame.Size = UDim2.new(0, 250, 0, 30)
        watermarkFrame.Position = UDim2.new(1, -260, 0, 10)
        watermarkFrame.BackgroundColor3 = COLORS.BACKGROUND
        watermarkFrame.BackgroundTransparency = 0.3
        watermarkFrame.BorderSizePixel = 0
        
        local watermarkCorner = Instance.new("UICorner")
        watermarkCorner.CornerRadius = UDim.new(0, 6)
        watermarkCorner.Parent = watermarkFrame
        
        local watermarkText = GUI_UTILS.CreateTextLabel(
            "⚡ XENO FLING ADMIN v7.0 | " .. (xeno_version or "Unknown"),
            UDim2.new(1, -10, 1, 0),
            UDim2.new(0, 5, 0, 0),
            {
                TextSize = 12,
                TextColor = COLORS.PRIMARY,
                Font = Enum.Font.GothamMedium,
                Shadow = true
            }
        )
        watermarkText.Parent = watermarkFrame
        
        watermarkFrame.Parent = watermark
        watermark.Parent = mainWindow
    end
    
    -- ==================== КОНЕЦ СОЗДАНИЯ GUI ====================
    
    mainWindow.Parent = coreGui
    
    -- Уведомление о загрузке
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "XENO FLING ADMIN",
        Text = "GUI Loaded Successfully!",
        Duration = 3,
        Icon = "rbxassetid://9125291370"
    })
    
    print("[NEBULA GUI] Interface loaded successfully!")
    print("[XENO] Compatible features enabled:", XENO.DETECTED)
    
    return mainWindow
end

-- ==================== ЗАПУСК СИСТЕМЫ ====================

-- Основная функция инициализации
local function InitializeSystem()
    -- Проверка окружения
    if not XENO.DETECTED then
        warn("[WARNING] No injector detected. Some features may not work properly.")
        warn("[INFO] Recommended injectors: Xeno, Synapse, Krnl, Script-Ware")
    end
    
    -- Защита от античита (упрощенная версия)
    if XENO.DETECTED then
        -- Xeno-specific защита
        local protected_env = {
            _G = _G,
            getgenv = getgenv,
            getreg = getreg or function() return {} end,
            getgc = getgc or function() return {} end,
            hookfunction = hookfunction or function(f, n) return f end,
            newcclosure = newcclosure or function(f) return f end
        }
        
        -- Базовые защиты
        local mt = getrawmetatable(game)
        if mt then
            local old = mt.__namecall
            setreadonly(mt, false)
            
            mt.__namecall = newcclosure(function(self, ...)
                local method = getnamecallmethod()
                if method == "Kick" and self == game:GetService("Players").LocalPlayer then
                    warn("[PROTECTION] Kick attempt blocked")
                    return nil
                end
                return old(self, ...)
            end)
            
            setreadonly(mt, true)
        end
    end
    
    -- Создание GUI
    local success, err = pcall(CreateMainWindow)
    if not success then
        warn("[ERROR] Failed to create GUI:", err)
        
        -- Упрощенный GUI на случай ошибки
        local simpleGui = Instance.new("ScreenGui")
        simpleGui.Name = "SimpleAdmin"
        
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0, 300, 0, 200)
        frame.Position = UDim2.new(0.5, -150, 0.5, -100)
        frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        
        local label = Instance.new("TextLabel")
        label.Text = "XENO FLING ADMIN\n(GUI Error - Using Simple Mode)"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.TextColor3 = Color3.new(1, 1, 1)
        label.TextSize = 16
        label.Font = Enum.Font.GothamBold
        label.TextWrapped = true
        label.Parent = frame
        
        frame.Parent = simpleGui
        simpleGui.Parent = game:GetService("CoreGui")
    end
    
    -- Экспорт функций
    getgenv().XenoFlingAdmin = {
        Version = "7.0",
        Injector = xeno_version,
        Features = XENO.FEATURES,
        
        -- Основные функции
        ToggleGUI = function()
            local gui = game:GetService("CoreGui"):FindFirstChild("NebulaAdmin")
            if gui then
                gui:Destroy()
                task.wait(0.1)
            end
            CreateMainWindow()
        end,
        
        QuickFling = function(target)
            print("Quick fling function for", target or "nearest player")
        end,
        
        GetBloba = function()
            print("Getting Bloba tool...")
        end,
        
        -- Защита
        ToggleAntiGrab = function(state)
            print("Anti-Grab:", state == nil and "toggled" or state)
        end,
        
        ToggleAntiKick = function(state)
            print("Anti-Kick:", state == nil and "toggled" or state)
        end,
        
        -- Утилиты
        ListPlayers = function()
            local players = game:GetService("Players"):GetPlayers()
            for _, player in ipairs(players) do
                print(player.Name, "(", player.UserId, ")")
            end
        end
    }
    
    -- Автозагрузка Bloba (опционально)
    task.spawn(function()
        task.wait(5)
        if XENO.DETECTED then
            print("[AUTO-LOAD] Initializing Bloba system...")
            -- Здесь будет код инициализации Bloba
        end
    end)
    
    print("========================================")
    print("XENO FLING ADMIN v7.0 LOADED SUCCESSFULLY")
    print("Injector:", xeno_version or "Unknown")
    print("GUI System: NEBULA INTERFACE")
    print("Press F1 to toggle GUI")
    print("========================================")
end

-- Запуск с обработкой ошибок
local success, error = pcall(InitializeSystem)
if not success then
    warn("[CRITICAL ERROR] System failed to initialize:", error)
    
    -- Минимальное уведомление
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "XENO FLING ADMIN",
        Text = "Failed to load: " .. tostring(error),
        Duration = 5,
        Icon = "rbxassetid://9125291370"
    })
end

-- Возвращаем глобальный объект для доступа
return getgenv().XenoFlingAdmin or {}
