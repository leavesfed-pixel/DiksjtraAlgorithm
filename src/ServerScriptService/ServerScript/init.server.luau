--This is just used to initiate the algorithm.
--The algorithm only runs on the cient for this demonstration.
print("Readn")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DijkstraScripts = ReplicatedStorage.DijkstraScripts
local GraphBuilder = require(DijkstraScripts.GraphBuilder)
local RouteFinder = require(DijkstraScripts.RouteFinder)
local NodesFolder = workspace:WaitForChild("Nodes", 10)
task.wait(10)
if not NodesFolder then
	error("Could not find the nodes folder in time")
end

local Nodes, AllPaths = GraphBuilder.BuildGraph(NodesFolder)
RouteFinder.FindShortestPath(Nodes["A"], Nodes["G"], Nodes, AllPaths)
