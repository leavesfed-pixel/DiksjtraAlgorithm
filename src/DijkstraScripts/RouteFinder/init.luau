local Classes = script.Parent.Classes
local Visuals = script.Parent.Visuals
-- stylua: ignore start

local Node        = require(Classes.Node)
local Path        = require(Classes.Path)
local Validation  = require(script.Parent.Validation)
local NodeVisuals = require(Visuals.NodeVisuals)

type Node = typeof(Node.new())
type Path = typeof(Path.new())
-- stylua: ignore end

--Returns the Node with the shortest WorkValue
local function GetNextNode(PossibleNodes: { [string]: Node }): Node
	local MinWork = math.huge -- infinite
	local NextNode = nil
	for _, PossibleNode in PossibleNodes do
		if PossibleNode.WorkingValue < MinWork then
			MinWork = PossibleNode.WorkingValue
			NextNode = PossibleNode
		end
	end

	return NextNode
end

--Finds the node at the other end of the path.
local function FindOtherNode(CurrentNode: Node, Nodes: { [string]: Node }, Path: Path): Node
	return (CurrentNode.Name ~= Path.Node1Name) and Nodes[Path.Node1Name] or Nodes[Path.Node2Name]
end

local function FindShortestRoute(
	StartNode: Node,
	EndNode: Node,
	AllPaths: { Path },
	Nodes: { [string]: Node }
): { Path } | nil
	local Epsilon = 0.0001
	local ShortestRoute = {} :: { Path }

	for _, CurrentPath in AllPaths do
		CurrentPath.Link.Enabled = false -- turns off all the beams
	end

	local CurrentNode = EndNode

	while CurrentNode ~= StartNode do
		local CurrentFinalValue = CurrentNode.FinalValue
		assert(CurrentFinalValue ~= nil, "Current node must have a FinalValue")

		local ChosenPath = nil :: Path?
		local PreviousNode = nil :: Node?

		for _, CurrentPath in CurrentNode.Paths do
			local OtherNode = FindOtherNode(CurrentNode, Nodes, CurrentPath)
			local OtherFinalValue = OtherNode.FinalValue

			if OtherFinalValue == nil then
				continue
			end

			local IsBackwardStep = OtherFinalValue < CurrentFinalValue
			local MatchesShortestRoute = math.abs((OtherFinalValue + CurrentPath.Distance) - CurrentFinalValue)
				<= Epsilon -- this is the condition from the book. Work = FinalValue of end node - FinalValue of startNodE

			if IsBackwardStep and MatchesShortestRoute then
				ChosenPath = CurrentPath
				PreviousNode = OtherNode
				break
			end
		end

		assert(ChosenPath and PreviousNode, "Could not reconstruct shortest route")

		ChosenPath.Link.Enabled = true
		ChosenPath.Link.Color = ColorSequence.new(Color3.fromRGB(0, 255, 17)) -- TURNS IT TO GREEN
		table.insert(ShortestRoute, 1, ChosenPath)

		CurrentNode = PreviousNode
	end

	return ShortestRoute
end

local RouteFinder = {}

function RouteFinder.FindShortestPath(
	StartNode: Node,
	EndNode: Node,
	Nodes: { [string]: Node },
	AllPaths: { Path }
): { Path } | nil
	StartNode.WorkingValue = 0
	StartNode.FinalValue = 0

	local PossibleNodes = {} :: { [string]: Node }

	local PathFound = false

	local CurrentNode = StartNode

	--Stores the next nodes we can process.
	--We select the one with the smallest work value.
	while not PathFound do
		local PossiblePaths = CurrentNode.Paths
		if Validation.IsEmpty(PossiblePaths) then
			error("Expects all Nodes to eventually lead to end point")
		end

		for _, CurrPath in PossiblePaths do
			local OtherNode: Node = FindOtherNode(CurrentNode, Nodes, CurrPath)
			local NewWorkingValue = CurrentNode.WorkingValue + CurrPath.Distance

			if NewWorkingValue < OtherNode.WorkingValue then
				OtherNode.WorkingValue = NewWorkingValue
				PossibleNodes[OtherNode.Name] = OtherNode
			end
			task.wait(2)

			CurrPath.Link.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0))
			NodeVisuals.UpdateHeader(OtherNode)
		end

		CurrentNode = GetNextNode(PossibleNodes)
		PossibleNodes[CurrentNode.Name] = nil
		CurrentNode.FinalValue = CurrentNode.WorkingValue
		NodeVisuals.UpdateHeader(CurrentNode)

		if CurrentNode.Name == EndNode.Name then
			PathFound = true
			warn("FOUND PATH!!!")
		end
	end

	if PathFound then
		task.wait(1)
		local ShortestRoute = FindShortestRoute(StartNode, EndNode, AllPaths, Nodes)
		if ShortestRoute then
			return ShortestRoute
		end
	end
end

return RouteFinder
