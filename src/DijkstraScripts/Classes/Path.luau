--Simple class that stores:
-- Part1 : "string" ("A", "B", "C", "D")
-- Part2 : "string"
-- Distance : number
-- Link : Beam

local Visuals = script.Parent.Parent.Visuals
local PathVisualizer = require(Visuals.PathVisualizer)

local function GetDistance(Part1: BasePart, Part2: BasePart): number
	return (Part1.Position - Part2.Position).Magnitude
end

local Path = {}
Path.__index = Path

function Path.new(Part1: BasePart, Part2: BasePart)
	local self = setmetatable({}, Path)
	local Distance = GetDistance(Part1, Part2)

	self.Distance = Distance
	self.Node1Name = Part1.Name
	self.Node2Name = Part2.Name

	self.Link = PathVisualizer.CreateLink(Part1, Part2)

	return self
end

return Path
