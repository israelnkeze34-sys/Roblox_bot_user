local Workspace = game:GetService("Workspace")

local spawnLocation = Workspace:FindFirstChildWhichIsA("SpawnLocation", true)
local spawnCFrame

if spawnLocation then
	spawnCFrame = spawnLocation.CFrame * CFrame.new(4, 3, 0)
else
	spawnCFrame = CFrame.new(0, 5, 0)
end

local npc = Instance.new("Model")
npc.Name = "GameHelperNPC"

local function createPart(name, size, color, offset, canCollide)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Color = color
	part.CFrame = spawnCFrame * CFrame.new(offset)
	part.Anchored = false
	part.CanCollide = canCollide
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Parent = npc
	return part
end

local root = createPart(
	"HumanoidRootPart",
	Vector3.new(2, 2, 1),
	Color3.new(1, 1, 1),
	Vector3.new(0, 0, 0),
	false
)
root.Transparency = 1

local torso = createPart(
	"Torso",
	Vector3.new(2, 2, 1),
	Color3.fromRGB(55, 126, 196),
	Vector3.new(0, 0, 0),
	true
)
local head = createPart(
	"Head",
	Vector3.new(2, 1, 1),
	Color3.fromRGB(255, 219, 172),
	Vector3.new(0, 1.5, 0),
	true
)
local rightArm = createPart(
	"Right Arm",
	Vector3.new(1, 2, 1),
	Color3.fromRGB(55, 126, 196),
	Vector3.new(1.5, 0, 0),
	true
)
local leftArm = createPart(
	"Left Arm",
	Vector3.new(1, 2, 1),
	Color3.fromRGB(55, 126, 196),
	Vector3.new(-1.5, 0, 0),
	true
)
local rightLeg = createPart(
	"Right Leg",
	Vector3.new(1, 2, 1),
	Color3.fromRGB(45, 55, 70),
	Vector3.new(0.5, -2, 0),
	true
)
local leftLeg = createPart(
	"Left Leg",
	Vector3.new(1, 2, 1),
	Color3.fromRGB(45, 55, 70),
	Vector3.new(-0.5, -2, 0),
	true
)

local function connectParts(name, part0, part1, c0, c1)
	local joint = Instance.new("Motor6D")
	joint.Name = name
	joint.Part0 = part0
	joint.Part1 = part1
	joint.C0 = c0
	joint.C1 = c1
	joint.Parent = part0
end

connectParts("RootJoint", root, torso, CFrame.new(), CFrame.new())
connectParts("Neck", torso, head, CFrame.new(0, 1, 0), CFrame.new(0, -0.5, 0))
connectParts(
	"Right Shoulder",
	torso,
	rightArm,
	CFrame.new(1, 0.5, 0),
	CFrame.new(-0.5, 0.5, 0)
)
connectParts(
	"Left Shoulder",
	torso,
	leftArm,
	CFrame.new(-1, 0.5, 0),
	CFrame.new(0.5, 0.5, 0)
)
connectParts(
	"Right Hip",
	torso,
	rightLeg,
	CFrame.new(1, -1, 0),
	CFrame.new(0.5, 1, 0)
)
connectParts(
	"Left Hip",
	torso,
	leftLeg,
	CFrame.new(-1, -1, 0),
	CFrame.new(-0.5, 1, 0)
)

local humanoid = Instance.new("Humanoid")
humanoid.DisplayName = "Game Helper"
humanoid.NameDisplayDistance = 60
humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
humanoid.WalkSpeed = 0
humanoid.JumpPower = 0
humanoid.Parent = npc

npc.PrimaryPart = root
npc.Parent = Workspace
