--There is no need to read this script

local Validation = {}

function Validation.IsUniqueNames(Parts: { BasePart }): boolean
	local UsedNames = {} :: { [string]: boolean }
	for _, Part in Parts do
		local PartName = string.upper(Part.Name)
		if UsedNames[PartName] then
			return false
		end
		UsedNames[PartName] = true
	end
	return true
end

function Validation.IsEnoughParts(Parts: { BasePart }): boolean
	return #Parts > 1
end

function Validation.AttributeExists(Part: BasePart, AttributeName: string): boolean
	return Part:GetAttribute(AttributeName) ~= nil
end

function Validation.IsValidNames(Parts: { BasePart }): boolean
	for _, Part in Parts do
		local PartName = Part.Name

		if not string.match(PartName, "^[A-Z]$") then
			return false
		end
	end

	return true
end

function Validation.IsEmpty(Tbl: {})
	return #Tbl == 0
end

return Validation
