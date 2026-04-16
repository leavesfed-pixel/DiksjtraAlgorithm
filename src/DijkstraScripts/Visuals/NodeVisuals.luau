local NodeVisuals = {}

local DefaultConfig = {
	Width = 4,
	Height = 7,
	TextSize = 18,
	StudsOffset = Vector3.new(0, 3, 0),
	BackgroundColor = Color3.fromRGB(25, 25, 25),
	TextColor = Color3.fromRGB(255, 255, 255),
	CornerRadius = UDim.new(0, 8),
}

local function MergeConfig(Config)
	local FinalConfig = table.clone(DefaultConfig)

	if Config then
		for Key, Value in Config do
			FinalConfig[Key] = Value
		end
	end

	return FinalConfig
end

local function FormatValue(Value: number?): string
	if Value == nil then
		return "nil"
	end

	if Value == math.huge then
		return "∞"
	end

	Value = math.round(Value * 1000) / 1000

	return tostring(Value)
end

local function GetHeaderText(Node): string
	return string.format("%s\nW: %s\nF: %s", Node.Name, FormatValue(Node.WorkingValue), FormatValue(Node.FinalValue))
end

function NodeVisuals.AddHeader(Node, Config)
	local FinalConfig = MergeConfig(Config)
	local Part = Node.Part

	local ExistingHeader = Part:FindFirstChild("NodeHeader")
	if ExistingHeader then
		ExistingHeader:Destroy()
	end

	local BillboardGui = Instance.new("BillboardGui")
	BillboardGui.Name = "NodeHeader"
	BillboardGui.Size = UDim2.fromScale(FinalConfig.Width, FinalConfig.Height)
	BillboardGui.StudsOffsetWorldSpace = FinalConfig.StudsOffset
	BillboardGui.AlwaysOnTop = true
	BillboardGui.Parent = Part

	local HeaderLabel = Instance.new("TextLabel")
	HeaderLabel.Name = "HeaderLabel"
	HeaderLabel.Size = UDim2.fromScale(1, 1)
	HeaderLabel.BackgroundTransparency = 0
	HeaderLabel.BackgroundColor3 = FinalConfig.BackgroundColor
	HeaderLabel.BorderSizePixel = 0
	HeaderLabel.TextColor3 = FinalConfig.TextColor
	HeaderLabel.TextScaled = false
	HeaderLabel.TextSize = FinalConfig.TextSize
	HeaderLabel.TextWrapped = true
	HeaderLabel.Font = Enum.Font.GothamBold
	HeaderLabel.Text = GetHeaderText(Node)
	HeaderLabel.Parent = BillboardGui

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = FinalConfig.CornerRadius
	Corner.Parent = HeaderLabel

	return BillboardGui
end

function NodeVisuals.UpdateHeader(Node)
	local Part = Node.Part
	local BillboardGui = Part:FindFirstChild("NodeHeader")

	if not BillboardGui then
		return NodeVisuals.AddHeader(Node)
	end

	local HeaderLabel = BillboardGui:FindFirstChild("HeaderLabel")
	if not HeaderLabel or not HeaderLabel:IsA("TextLabel") then
		return NodeVisuals.AddHeader(Node)
	end

	HeaderLabel.Text = GetHeaderText(Node)

	return BillboardGui
end

function NodeVisuals.RemoveHeader(Node)
	local Part = Node.Part
	local BillboardGui = Part:FindFirstChild("NodeHeader")

	if BillboardGui then
		BillboardGui:Destroy()
	end
end

return NodeVisuals
