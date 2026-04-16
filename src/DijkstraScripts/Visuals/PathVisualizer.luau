local PathVisualizer = {}

local function GetDistance(Part1: BasePart, Part2: BasePart): number
	return (Part1.Position - Part2.Position).Magnitude
end

local function GetDistanceLabel(Link: Beam): TextLabel?
	local MarkerReference = Link:FindFirstChild("MarkerPartReference")
	if not MarkerReference or not MarkerReference:IsA("ObjectValue") then
		return nil
	end

	local MarkerPart = MarkerReference.Value
	if not MarkerPart or not MarkerPart:IsA("BasePart") then
		return nil
	end

	local BillboardGui = MarkerPart:FindFirstChild("DistanceBillboard")
	if not BillboardGui or not BillboardGui:IsA("BillboardGui") then
		return nil
	end

	local DistanceLabel = BillboardGui:FindFirstChild("DistanceLabel")
	if not DistanceLabel or not DistanceLabel:IsA("TextLabel") then
		return nil
	end

	return DistanceLabel
end

local function SetLinkColor(Link: Beam, Color: Color3)
	Link.Color = ColorSequence.new(Color)

	local DistanceLabel = GetDistanceLabel(Link)
	if DistanceLabel then
		DistanceLabel.TextColor3 = Color
	end
end

function PathVisualizer.MakeRed(Link: Beam)
	SetLinkColor(Link, Color3.fromRGB(255, 60, 60))
end

function PathVisualizer.MakeGreen(Link: Beam)
	SetLinkColor(Link, Color3.fromRGB(60, 255, 60))
end

function PathVisualizer.CreateLink(Part1: BasePart, Part2: BasePart): Beam
	local Distance = GetDistance(Part1, Part2)
	local Midpoint = (Part1.Position + Part2.Position) / 2

	local Attachment1 = Instance.new("Attachment")
	Attachment1.Position = Vector3.zero
	Attachment1.Parent = Part1

	local Attachment2 = Instance.new("Attachment")
	Attachment2.Position = Vector3.zero
	Attachment2.Parent = Part2

	local Link = Instance.new("Beam")
	Link.Attachment0 = Attachment1
	Link.Attachment1 = Attachment2
	Link.CurveSize0 = 0
	Link.CurveSize1 = 0
	Link.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
	Link.Parent = Part1

	local MarkerPart = Instance.new("Part")
	MarkerPart.Name = "DistanceMarker"
	MarkerPart.Size = Vector3.new(0.2, 0.2, 0.2)
	MarkerPart.Position = Midpoint
	MarkerPart.Anchored = true
	MarkerPart.CanCollide = false
	MarkerPart.CanTouch = false
	MarkerPart.CanQuery = false
	MarkerPart.Transparency = 1
	MarkerPart.Parent = workspace

	local BillboardGui = Instance.new("BillboardGui")
	BillboardGui.Name = "DistanceBillboard"
	BillboardGui.Size = UDim2.fromOffset(100, 40)
	BillboardGui.AlwaysOnTop = true
	BillboardGui.Adornee = MarkerPart
	BillboardGui.Parent = MarkerPart

	local DistanceLabel = Instance.new("TextLabel")
	DistanceLabel.Name = "DistanceLabel"
	DistanceLabel.Size = UDim2.fromScale(1, 1)
	DistanceLabel.BackgroundTransparency = 1
	DistanceLabel.TextScaled = true
	DistanceLabel.Font = Enum.Font.GothamBold
	DistanceLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	DistanceLabel.TextStrokeTransparency = 0
	DistanceLabel.Text = string.format("%.1f", Distance)
	DistanceLabel.Parent = BillboardGui

	local MarkerReference = Instance.new("ObjectValue")
	MarkerReference.Name = "MarkerPartReference"
	MarkerReference.Value = MarkerPart
	MarkerReference.Parent = Link

	return Link
end

return PathVisualizer
