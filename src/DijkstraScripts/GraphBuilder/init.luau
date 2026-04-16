--Accepts all the children inside of an instance or folder and returns a table of only the BasePart instances inside.
--So children such as other scripts, forces, vector3s, are all ignored. Only physical parts are returned
local Classes = script.Parent.Classes
local Visuals = script.Parent.Visuals

local NodeVisuals = require(Visuals.NodeVisuals)

local Validation = require(script.Parent.Validation)
local Path = require(Classes.Path)
local Node = require(Classes.Node)

type Path = typeof(Path.new())
type Node = typeof(Node.new())

local function FilterForParts(Chilren: { Instance }): { BasePart }
	local Parts = {} :: { BasePart } -- Array/table of baseparts
	for _, Child in Chilren do
		if Child:IsA("BasePart") then
			table.insert(Parts, Child)
		end
	end
	return Parts
end

local function CreateNodes(Parts: { BasePart }): { [string]: Node }
	local NodeDictionary = {} :: { [string]: Node }
	for _, Part in Parts do
		local NewNode = Node.new(Part)
		NodeVisuals.AddHeader(NewNode)
		NodeDictionary[Part.Name] = NewNode
	end
	return NodeDictionary
end

local function GetConnections(Part: BasePart): { string }
	local ConnectionString = Part:GetAttribute("Connections")
	local Connections = {} :: { string }

	if typeof(ConnectionString) ~= "string" then
		return Connections
	end

	for Index = 1, #ConnectionString do
		table.insert(Connections, string.sub(ConnectionString, Index, Index))
	end

	return Connections
end

local function CreatePath(Part1: BasePart, Part2: BasePart): Path
	return Path.new(Part1, Part2)
end

local function IsValid(Parts: { BasePart }): boolean
	if not Validation.IsEnoughParts(Parts) then
		warn("Parent must have at least 2 basepart children.")
		return false
	end
	if not Validation.IsUniqueNames(Parts) then
		warn("All children must have a Unique name (A-Z). Note: This is not case sensitive.")
		return false
	end
	if not Validation.IsValidNames(Parts) then
		warn("All children must have a single Letter capititlized name")
		return false
	end
	return true
end

local GraphBuilder = {}

function GraphBuilder.BuildGraph(PartFolder: Folder): ({ [string]: Node }?, { Path }?)
	local Parts = FilterForParts(PartFolder:GetChildren()) -- Only returns a table of Base parts
	if not IsValid(Parts) then
		return
	end

	local Nodes = CreateNodes(Parts)
	local AllPaths = {} :: { Path }

	for _, FNode in Nodes do
		local FirstPart = FNode.Part
		if not Validation.AttributeExists(FirstPart, "Connections") then
			continue
		end

		local Connections = GetConnections(FirstPart)
		for _, OtherNodeName: string in Connections do
			local OtherNode = Nodes[OtherNodeName]
			local SecondPart = OtherNode.Part

			local NewPath = CreatePath(FirstPart, SecondPart)

			--Saves the path to both of the nodes.
			table.insert(AllPaths, NewPath)
			table.insert(FNode.Paths, NewPath)
			table.insert(OtherNode.Paths, NewPath)
		end
	end

	return Nodes, AllPaths
end

return GraphBuilder
