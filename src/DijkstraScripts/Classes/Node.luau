--Basic class that stores:
--  NodeName (A,B,C,D,E,F,G...)
--  Connections : {Connection)
--  WorkingValue
--  FinalValue
local Classes = script.Parent
local Path = require(Classes.Path)

type Path = typeof(Path.new())

local Node = {}
Node.__index = Node

function Node.new(Part: BasePart)
	local self = setmetatable({}, Node)
  -- stylua: ignore start
  
    self.Part         = Part
    self.Name         = Part.Name
    self.Paths        = {} :: {Path}
    self.WorkingValue = math.huge
    self.FinalValue   = nil 

	-- stylua: ignore end
	return self
end

return Node
