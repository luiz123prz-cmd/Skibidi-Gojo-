
local currentMoveset = 1

task.spawn(function()
	for i = 1, 35 do
		pcall(function()
			game.Players.LocalPlayer.Character:WaitForChild('BarrageBind'):Destroy()
		end)
		wait()
	end
end)
local RunService=game:GetService("RunService")
local Players=game:GetService("Players")
local TweenService=game:GetService("TweenService")
local UIS=game:GetService("UserInputService")
local MANGA_FONTE="12187375716"
local function MangaBubble(root,text,color)
coroutine.wrap(function()
local D=Instance.new("BillboardGui");local C=Instance.new("Frame");local S=Instance.new("TextLabel")
D.Size=UDim2.new(15,0,15,0);D.StudsOffset=Vector3.new(-3,1.4,0);D.AlwaysOnTop=true;D.Parent=root
C.AnchorPoint=Vector2.new(.5,.5);C.Position=UDim2.new(.5,0,.5,0);C.Size=UDim2.new(.1,0,.2,0);C.BackgroundTransparency=1;C.Parent=D
S.FontFace=Font.new("rbxassetid://"..MANGA_FONTE,Enum.FontWeight.Bold,Enum.FontStyle.Italic)
S.TextColor3=color or Color3.new(0,0,0);S.TextScaled=true;S.AnchorPoint=Vector2.new(.5,.5);S.TextTransparency=1
S.TextStrokeTransparency=0;S.TextStrokeColor3=Color3.new(1,1,1)
S.Position=UDim2.new(.5,0,.5,0);S.Size=UDim2.new(.85,0,.35,0);S.BackgroundTransparency=1;S.Parent=C;S.Text=text
C.BackgroundColor3=Color3.new(1,1,1)
TweenService:Create(S,TweenInfo.new(.5),{TextTransparency=0}):Play();TweenService:Create(C,TweenInfo.new(.5),{BackgroundTransparency=0.2}):Play()
task.wait(1.5);TweenService:Create(S,TweenInfo.new(.5),{TextTransparency=1}):Play();TweenService:Create(C,TweenInfo.new(.5),{BackgroundTransparency=1}):Play()
task.wait(.5);D:Destroy()
end)()
end
local LocalPlayer=Players.LocalPlayer
if not workspace:FindFirstChild("Thrown") then local t=Instance.new("Folder",workspace);t.Name="Thrown" end
if not workspace:FindFirstChild("Live") then local l=Instance.new("Folder",workspace);l.Name="Live" end
loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Move-Creator-Template-Loadstring-Source-52223"))()
local ParticleHandler=loadstring(game:HttpGet("https://raw.githubusercontent.com/skibiditoiletfan2007/KOKUSENNN/refs/heads/main/ParticleHandler.lua"))()
local LightningBolt=loadstring(game:HttpGet("https://raw.githubusercontent.com/skibiditoiletfan2007/KOKUSENNN/refs/heads/main/LightningBolt.lua"))()
local Trove=loadstring(game:HttpGet("https://raw.githubusercontent.com/skibiditoiletfan2007/KOKUSENNN/refs/heads/main/Trove.lua"))()
local Resources=game.ReplicatedStorage:FindFirstChild("Resources") or game.ReplicatedStorage
local Gojo=Resources:FindFirstChild("Gojo")
if not Gojo then
local ok,result=pcall(function() return game:GetObjects("rbxassetid://97406440754007") end)
if ok and result and result[1] then Gojo=result[1];Gojo.Name="Gojo";Gojo.Parent=Resources end
end

local OrbAsset = nil
task.spawn(function()
local ok,result=pcall(function() return game:GetObjects("rbxassetid://16693150833") end)
if ok and result and result[1] then OrbAsset=result[1];OrbAsset.Parent=Resources;OrbAsset.Name="OrbAsset" end
end)
local SOUNDS={"Jamada.MP3","PurpleStartup.mp3","PurpleShoot.mp3","BlackFlash.mp3","M1Hit1.mp3","M1Hit2.mp3","M1Hit3.mp3","M1Hit4.mp3","ReversalRedFire.mp3","AwakenVoiceline.mp3","AwakenActivate.mp3"}
spawn(function()
pcall(function() makefolder("TSEKSounds") end)
local httpRequest=http and http.request or request or (syn and syn.request) or (fluxus and fluxus.request)
if not httpRequest then return end
for _,name in ipairs(SOUNDS) do
pcall(function()
if not isfile("TSEKSounds/"..name) then
local r=httpRequest({Url="https://github.com/skibiditoiletfan2007/TSEKSounds/raw/main/"..name,Method="GET"})
if r and r.Body then writefile("TSEKSounds/"..name,r.Body) end
end
end)
end
end)
local function Notification(text,duration)
task.spawn(function()
task.wait(2)
pcall(function()
game.StarterGui:SetCore("SendNotification",{Title="The Sorcerer Everybody Knows",Text=text,Icon="rbxassetid://15029401778",Duration=duration or 5})
end)
end)
end
local function LoadAnimation(animator,id)
local a=Instance.new("Animation");a.AnimationId="rbxassetid://"..tostring(id):gsub("rbxassetid://","")
return animator:LoadAnimation(a)
end
local function IsAnimPlaying(animator,id)
for _,track in pairs(animator:GetPlayingAnimationTracks()) do if track.Animation.AnimationId:match(tostring(id)) then return track end end
return nil
end
local function GetThrown()
if not workspace:FindFirstChild("Thrown") then local t=Instance.new("Folder",workspace);t.Name="Thrown" end
return workspace.Thrown
end
local function GetAsset(template,props)
local clone=template:Clone()
if props then for k,v in pairs(props) do pcall(function() clone[k]=v end) end end
return clone
end
local function EmitAll(model,count)
for _,desc in pairs(model:GetDescendants()) do
if desc:IsA("ParticleEmitter") then
task.delay(desc:GetAttribute("EmitDelay") or 0,function() desc:Emit(desc:GetAttribute("EmitCount") or count) end)
end
end
end
local function PlaySound(parent,soundName,props)
spawn(function()
local snd=Instance.new("Sound",parent)
snd.Volume=props and props.Volume or 2
if props and props.PlayOnRemove then snd.PlayOnRemove=true end
if props and props.TimePosition then snd.TimePosition=props.TimePosition end
if props and props.PlaybackSpeed then snd.PlaybackSpeed=props.PlaybackSpeed end
pcall(function() local ok,path=pcall(getcustomasset,"TSEKSounds/"..soundName);if ok and path then snd.SoundId=path end end)
if not(props and props.PlayOnRemove) then snd:Play() end
if props and props.PlayOnRemove then snd:Destroy() else game.Debris:AddItem(snd,props and props.Duration or 5) end
end)
end
local connections={}

local TextService = game:GetService("TextService")
local GOJO_FACE = "rbxthumb://type=Asset&id=106409461619760&w=150&h=150"

local function easeOutQuad_KJ(x)
	return 1 + 2.70158 * math.pow(x-1,3) + 1.70158 * math.pow(x-1,2)
end
local function getKJColor(t, keypoints)
	for i = 1, #keypoints-1 do
		if keypoints[i].Time <= t and t <= keypoints[i+1].Time then
			local alpha = (t - keypoints[i].Time) / (keypoints[i+1].Time - keypoints[i].Time)
			return keypoints[i].Value:lerp(keypoints[i+1].Value, alpha)
		end
	end
	return keypoints[1].Value
end
local function createKJTemplate(faceId)
	local sg = Instance.new("ScreenGui")
	sg.Name = "KJDialogue"; sg.ResetOnSpawn = false
	sg.DisplayOrder = 1000; sg.IgnoreGuiInset = true
	local holder = Instance.new("Frame", sg)
	holder.Name = "Holder"; holder.Size = UDim2.new(1,0,1,0)
	holder.Position = UDim2.new(0.5,0,1,0); holder.AnchorPoint = Vector2.new(0.5,1)
	holder.BackgroundTransparency = 1; holder.ClipsDescendants = false; holder.ZIndex = 10
	local faceImg = Instance.new("ImageLabel", holder)
	faceImg.Name = "SpeakerFace"; faceImg.Size = UDim2.new(0,80,0,80)
	faceImg.Position = UDim2.new(0.5,0,1,-120); faceImg.AnchorPoint = Vector2.new(0.5,1)
	faceImg.BackgroundTransparency = 1; faceImg.Image = faceId or GOJO_FACE; faceImg.ZIndex = 15
	local template = Instance.new("Frame", holder)
	template.Name = "Template"; template.Size = UDim2.new(1,0,1,0)
	template.BackgroundTransparency = 1; template.ClipsDescendants = false; template.ZIndex = 10
	return sg
end
local function retireKJTexts(frame)
	for _, v in frame:GetChildren() do
		if v.Name == "letter" then
			v:SetAttribute("Ending", true)
			TweenService:Create(v, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
				Position = v.Position + UDim2.new(0,0,0,50),
				TextTransparency = 1, TextStrokeTransparency = 1
			}):Play()
			game:GetService("Debris"):AddItem(v, 0.5)
		end
	end
end
local function KJDialogue(textData, faceId)
	local pg = LocalPlayer:WaitForChild("PlayerGui")
	local guiName = "GojoKJUI"
	local existing = pg:FindFirstChild(guiName)
	if existing then existing:Destroy() end
	local gui = createKJTemplate(faceId)
	gui.Name = guiName; gui.Parent = pg
	local templateFrame = gui.Holder.Template
	local totalWidth, currentX, typeDelay = 0, 0, 0
	for _, textPart in ipairs(textData) do
		local chars = string.split(textPart.Text, "")
		local font = textPart.Bold and Enum.Font.SourceSansBold or textPart.Italic and Enum.Font.SourceSansItalic or Enum.Font.SourceSans
		for _, ch in chars do
			totalWidth = totalWidth + TextService:GetTextSize(ch, 25, font, Vector2.new(100,100)).X
		end
	end
	for _, textPart in ipairs(textData) do
		local chars = string.split(textPart.Text, "")
		local font = textPart.Bold and Enum.Font.SourceSansBold or textPart.Italic and Enum.Font.SourceSansItalic or Enum.Font.SourceSans
		for _, ch in chars do
			local textSize = TextService:GetTextSize(ch, 25, font, Vector2.new(100,100))
			local letter = Instance.new("TextLabel")
			letter.AnchorPoint = Vector2.new(0,0.5)
			letter.Position = UDim2.new(0.5, currentX - totalWidth/2, 0.5, 120)
			letter.Size = UDim2.new(0, textSize.X, 0, textSize.Y)
			letter.Text = ch; letter.Name = "letter"; letter.Font = font
			letter.TextSize = 25; letter.ZIndex = 20; letter.Parent = templateFrame
			letter.BackgroundTransparency = 1
			letter.TextStrokeColor3 = textPart.TextStrokeColor or Color3.new(0,0,0)
			letter.TextStrokeTransparency = 1; letter.TextTransparency = 1
			local finalX = currentX - totalWidth/2
			local startingX = finalX + 100
			task.delay(typeDelay, function()
				local startTimeOs = os.clock()
				repeat
					local progress = math.min((os.clock() - startTimeOs) / 0.35, 1)
					local shakeProgress = math.min((os.clock() - startTimeOs) / textPart.Shake.Lifetime, 1)
					local shake = not textPart.Shake.Enabled and UDim2.new(0,0,0,0) or UDim2.new(0,math.random(-textPart.Shake.Intensity,textPart.Shake.Intensity)*(1-shakeProgress),0,math.random(-textPart.Shake.Intensity,textPart.Shake.Intensity)*(1-shakeProgress))
					local fade = 1 - easeOutQuad_KJ(progress)
					local currentXPos = startingX + (finalX - startingX) * easeOutQuad_KJ(progress)
					if letter and letter.Parent then
						letter.TextStrokeTransparency = (1-progress)^10
						letter.TextTransparency = fade
						letter.TextSize = 25 + 25 * fade
						letter.TextColor3 = getKJColor(progress, textPart.Color.Keypoints)
						letter.Position = UDim2.new(0.5, currentXPos, 0.5, 120) + shake
					end
					task.wait()
				until os.clock() - startTimeOs > math.max(0.35, textPart.Shake.Lifetime) or not letter or not letter:IsDescendantOf(gui) or letter:GetAttribute("Ending")
				if letter and letter.Parent then
					letter.TextStrokeTransparency = 0; letter.TextTransparency = 0
					letter.TextSize = 25
					letter.TextColor3 = textPart.Color.Keypoints[#textPart.Color.Keypoints].Value
					letter.Position = UDim2.new(0.5, finalX, 0.5, 120)
				end
			end)
			typeDelay = typeDelay + textPart.TypeSpeed
			currentX = currentX + textSize.X + 1
		end
	end
	task.spawn(function()
		task.wait(5)
		if gui and gui.Parent then
			retireKJTexts(gui.Holder.Template)
			task.wait(1); gui:Destroy()
		end
	end)
end

local function mkKJText(text, r, g, b, bold, shake)
	return {
		Text=text,
		Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(r,g,b)),ColorSequenceKeypoint.new(1,Color3.fromRGB(r,g,b))}),
		TextStrokeColor=Color3.new(0,0,0),
		Bold=bold or false, Italic=false,
		Shake={Enabled=shake or false,Intensity=2,Lifetime=1},
		TypeSpeed=0.04
	}
end

local function spawnPrideSymbol()
	pcall(function()
		local t1=game.ReplicatedStorage.Emotes.VFX.RealAssets.Pride.Symbol.Attachment:Clone()
		t1.Parent = hrp
		for _,cl in ipairs(t1:GetChildren()) do
			if cl:IsA("ParticleEmitter") then cl:Emit(15); cl.Enabled=false end
		end
	end)
end

local function DoTheGojo(character)
if not character then return end
local humanoid=character:WaitForChild("Humanoid",5)
local hrp=character:WaitForChild("HumanoidRootPart",5)
if not humanoid or not hrp then return end
local animator=humanoid:WaitForChild("Animator",5)
if not animator then return end
task.spawn(function()
	for i=1,35 do
		pcall(function() character:WaitForChild('BarrageBind',0.1):Destroy() end)
		wait()
	end
end)
task.spawn(function()
local ok, objects = pcall(function() return game:GetObjects("rbxassetid://15788787606") end)
if ok and objects and #objects > 0 then
local realm = objects[1]
realm.Parent = workspace
pcall(function()
realm:PivotTo(CFrame.new(hrp.Position.X, hrp.Position.Y - 3, hrp.Position.Z))
end)

local hiddenParts = {}
for _, part in pairs(character:GetDescendants()) do
if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part:IsDescendantOf(character) then
local isMeshOrSpecial = part.Parent:IsA("Accessory") or part.Parent:IsA("Tool")
if not isMeshOrSpecial then
hiddenParts[part] = part.Transparency
part.Transparency = 1
end
end
end
task.wait(1)

for part, originalTransp in pairs(hiddenParts) do
part.Transparency = originalTransp
end
local spawnAnim=Instance.new("Animation")
spawnAnim.AnimationId="rbxassetid://136370737633649"
local spawnTrack=animator:LoadAnimation(spawnAnim)
spawnTrack.Priority=Enum.AnimationPriority.Action4
spawnTrack:Play()

task.spawn(function()
local screenGui=Instance.new("ScreenGui")
screenGui.Name="SpawnScreen"
screenGui.IgnoreGuiInset=true
screenGui.ResetOnSpawn=false
screenGui.Parent=LocalPlayer.PlayerGui
local bg=Instance.new("Frame",screenGui)
bg.Size=UDim2.new(1,0,1,0)
bg.BackgroundColor3=Color3.new(0,0,0)
bg.BorderSizePixel=0
bg.BackgroundTransparency=1
local label=Instance.new("TextLabel",bg)
label.Size=UDim2.new(1,0,0,60)
label.Position=UDim2.new(0,0,0.5,-30)
label.BackgroundTransparency=1
label.Text="And The strongest of today....is Back"
label.Font=Enum.Font.GothamBold
label.TextSize=32
label.TextColor3=Color3.fromRGB(80,140,255)
label.TextTransparency=1
local spawnIcon=Instance.new("ImageLabel",bg)
spawnIcon.Size=UDim2.new(0,120,0,120)
spawnIcon.Position=UDim2.new(0.5,-60,0.5,-100)
spawnIcon.BackgroundTransparency=1
spawnIcon.Image="rbxassetid://127086256376602"
spawnIcon.ImageTransparency=1

TweenService:Create(bg,TweenInfo.new(0.5),{BackgroundTransparency=0}):Play()
task.wait(0.6)
TweenService:Create(spawnIcon,TweenInfo.new(0.8),{ImageTransparency=0}):Play()
TweenService:Create(label,TweenInfo.new(0.8),{TextTransparency=0}):Play()
task.wait(2.2)
TweenService:Create(spawnIcon,TweenInfo.new(0.5),{ImageTransparency=1}):Play()
TweenService:Create(label,TweenInfo.new(0.5),{TextTransparency=1}):Play()
task.wait(0.5)
TweenService:Create(bg,TweenInfo.new(0.8),{BackgroundTransparency=1}):Play()
task.wait(0.8)
screenGui:Destroy()

local head = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Head")
if head then
local Chat = game:GetService("Chat")
local snd = Instance.new("Sound", workspace)
snd.SoundId = "rbxassetid://121164995355332"
snd.Volume = 2
snd:Play()
game.Debris:AddItem(snd, 5)
Chat:Chat(head,"LET'S GET...")
task.wait(0.5)
Chat:Chat(head,"...A LITTLE CRAZY.")
end
end)
task.delay(3,function()
spawnTrack:Stop(0.4)
game.Debris:AddItem(realm,1)
end)
else
local spawnAnim=Instance.new("Animation")
spawnAnim.AnimationId="rbxassetid://136370737633649"
local spawnTrack=animator:LoadAnimation(spawnAnim)
spawnTrack.Priority=Enum.AnimationPriority.Action4
spawnTrack:Play()
task.delay(3,function() spawnTrack:Stop(0.4) end)
end
end)

local ID_IDLE_ORIGINAL = "104862750267967"
local ID_IDLE_NOVA = "118383042869348"
local customIdleTrack = nil
local idleTrack = nil

animator.AnimationPlayed:Connect(function(track)
local animId = track.Animation.AnimationId
if animId:match(ID_IDLE_ORIGINAL) then
track:Stop()
if customIdleTrack then customIdleTrack:Stop() end
local anim = Instance.new("Animation")
anim.AnimationId = "rbxassetid://" .. ID_IDLE_NOVA
customIdleTrack = animator:LoadAnimation(anim)
customIdleTrack.Looped = true
customIdleTrack.Priority = Enum.AnimationPriority.Idle
customIdleTrack:Play()
idleTrack = customIdleTrack
end
end)

humanoid.Running:Connect(function(speed)
if speed <= 0.5 then
if not customIdleTrack then
local anim = Instance.new("Animation")
anim.AnimationId = "rbxassetid://" .. ID_IDLE_NOVA
customIdleTrack = animator:LoadAnimation(anim)
customIdleTrack.Looped = true
customIdleTrack.Priority = Enum.AnimationPriority.Idle
customIdleTrack:Play()
idleTrack = customIdleTrack
end
else
if customIdleTrack then
customIdleTrack:Stop()
customIdleTrack = nil
idleTrack = nil
end
end
end)

local function StopAllAnims()
for _,track in pairs(humanoid:GetPlayingAnimationTracks()) do
if track~=customIdleTrack then track:Stop(0) end
end
if customIdleTrack and not customIdleTrack.IsPlaying then customIdleTrack:Play(0.2) end
end
character.DescendantAdded:Connect(function(desc)
pcall(function()
if desc:IsA("Sound") then
local sid = desc.SoundId
if sid ~= "" and sid ~= "rbxassetid://14762034452" and sid ~= "rbxassetid://12982132788" and sid ~= "rbxassetid://15955559676" and sid ~= "rbxassetid://15996452516" then
task.wait()
pcall(function() desc:Destroy() end)
end
end
if desc:IsA("BodyVelocity") and desc.Name == "VUP" then
desc.MaxForce = Vector3.zero
desc.Velocity = Vector3.zero
task.wait()
pcall(function() desc:Destroy() end)
end
end)
end)

local animConn=animator.AnimationPlayed:connect(function(track)
local id=track.Animation.AnimationId
if id:match("15955393872") then
track:AdjustWeight(-9999999,0)
local preAnim=LoadAnimation(animator,18716470698)
preAnim.Priority=Enum.AnimationPriority.Action4
preAnim:Play()
task.wait(2)
preAnim:Stop(0)
local sjwIdle=LoadAnimation(animator,18459183268)
sjwIdle.Priority=Enum.AnimationPriority.Action4
sjwIdle.Looped=true
sjwIdle:Play()
task.delay(3,function() sjwIdle:Stop(0.3) end)
local barrierAnim=LoadAnimation(animator,18903642853)
barrierAnim:Play()
barrierAnim.TimePosition=1.3
task.wait(0.25)
local snd=Instance.new("Sound",workspace)
snd.SoundId="rbxassetid://18846960753";snd.Volume=4;snd.TimePosition=1.55;snd:Play()
task.delay(5,function() pcall(function() snd:Destroy() end) end)
local wallFX=game.ReplicatedStorage.Resources.Sorcerer.WallFX:Clone()
wallFX:PivotTo(hrp.CFrame*CFrame.new(0,0,-6));wallFX.Parent=GetThrown()
local lighting=game.ReplicatedStorage.Resources.Sorcerer.Lighting:Clone()
lighting.Parent=game.Lighting
local barrier=game.ReplicatedStorage.Resources.Sorcerer.LimitlessBarrier:Clone()
barrier:PivotTo(hrp.CFrame);barrier.Parent=GetThrown()
local sphere=barrier.Sphere
task.delay(10,function() pcall(function() wallFX:Destroy();lighting:Destroy();barrier:Destroy() end) end)
task.delay(0.085,function()
	for _,v in pairs(wallFX.FirstSlam:GetDescendants()) do
		if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount")) end
	end
end)
task.delay(0,function()
	task.spawn(function()
		local cc=Instance.new("ColorCorrectionEffect",game.Lighting);cc.Name="cloned"
		local bs=lighting.BarrierScreen
		TweenService:Create(cc,TweenInfo.new(0.35,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Brightness=bs.Brightness,Contrast=bs.Contrast,Saturation=bs.Saturation,TintColor=bs.TintColor}):Play()
		task.wait(2)
		TweenService:Create(cc,TweenInfo.new(0.6,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{Brightness=0,Contrast=0,Saturation=0}):Play()
		task.wait(1);cc:Destroy()
	end)
	task.spawn(function()
		wallFX.Final.BarrierCrater.Transparency=0;wallFX.Final.FinalCrater.Transparency=0
		wallFX.Final.FinalCrater.Color3=Color3.fromRGB(100,600,2000)
		TweenService:Create(wallFX.Final.FinalCrater,TweenInfo.new(4,Enum.EasingStyle.Quint,Enum.EasingDirection.InOut),{Color3=Color3.fromRGB(0,0,0),Transparency=1}):Play()
		task.wait(5)
		TweenService:Create(wallFX.Final.BarrierCrater,TweenInfo.new(3,Enum.EasingStyle.Cubic,Enum.EasingDirection.InOut),{Transparency=1}):Play()
	end)
	task.spawn(function()
		TweenService:Create(workspace.Camera,TweenInfo.new(0.6,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{FieldOfView=80}):Play()
		task.wait(2.14)
		TweenService:Create(workspace.Camera,TweenInfo.new(1.35,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{FieldOfView=65}):Play()
	end)
	for _,v in pairs(barrier.Core.Appear:GetDescendants()) do
		if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount")) end
	end
	for _,v in pairs(barrier.Core.BarrierFX:GetDescendants()) do
		if v:IsA("ParticleEmitter") then v.Enabled=true end
	end
	task.delay(2,function()
		for _,v in pairs(barrier.Core.BarrierFX:GetDescendants()) do
			if v:IsA("ParticleEmitter") then v.Enabled=false end
		end
	end)
	for _,v in pairs(barrier.Core.BeamRings:GetDescendants()) do
		if v:IsA("Beam") then
			v.Enabled=true
			TweenService:Create(v,TweenInfo.new(2.15,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{Brightness=0}):Play()
		end
	end
	local function spawnWindRing()
		local ring=barrier.WindRing:Clone()
		ring:SetPrimaryPartCFrame(ring.PrimaryPart.CFrame*CFrame.Angles(0,math.rad(math.random(0,360)),0))
		local cloned=ring.Start:Clone();cloned.Name="ClonedMesh";cloned.Parent=barrier.CurrentTweens
		TweenService:Create(cloned.Decal,TweenInfo.new(0.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=0.9}):Play()
		TweenService:Create(cloned,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=ring.End.Size,CFrame=ring.End.CFrame}):Play()
		TweenService:Create(cloned.Mesh,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=ring.End.Mesh.Scale}):Play()
		task.wait(0.2)
		TweenService:Create(cloned.Decal,TweenInfo.new(1,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{Transparency=1}):Play()
		task.wait(1.2);cloned:Destroy()
	end
	local function spawnSphere()
		local s=Random.new():NextNumber(24,26)
		local sc=sphere:Clone();sc.Name="Cloned";sc.Parent=barrier.CurrentTweens
		TweenService:Create(sc,TweenInfo.new(0.3,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{Size=Vector3.new(s,s,s),Transparency=3.65}):Play()
		task.wait(0.3)
		TweenService:Create(sc,TweenInfo.new(0.3,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Size=Vector3.new(0,0,0),Transparency=1}):Play()
		task.wait(0.3);sc:Destroy()
	end
	task.spawn(function() for _=1,13 do spawn(spawnSphere);task.wait(0.15) end end)
	for _=1,13 do spawn(spawnWindRing);task.wait(0.15) end
end)
task.delay(2.29,function()
	local snd2=Instance.new("Sound",workspace)
	snd2.SoundId="rbxassetid://18846960425";snd2.Volume=4;snd2.TimePosition=1.55;snd2:Play()
	task.delay(5,function() pcall(function() snd2:Destroy() end) end)
	for _,v in pairs(barrier.Core.EndEmit:GetDescendants()) do
		if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount")) end
	end
	for _,v in pairs(wallFX.Final:GetDescendants()) do
		if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount")) end
	end
	task.spawn(function()
		local imp=lighting.ImpactFrameWhite
		imp.Enabled=true;task.wait(0.045);imp.Enabled=false;imp.Enabled=true;task.wait(0.045);imp.Enabled=false
		local bf=lighting.BarrierFinal:Clone();bf.Name="cloned2";bf.Parent=game.Lighting
		TweenService:Create(bf,TweenInfo.new(0.6,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Brightness=0,Contrast=0,Saturation=0,TintColor=Color3.fromRGB(255,255,255)}):Play()
		task.wait(1.5);bf:Destroy()
	end)
	task.spawn(function()
		TweenService:Create(workspace.Camera,TweenInfo.new(0.2,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{FieldOfView=98}):Play()
		task.wait(0.2)
		TweenService:Create(workspace.Camera,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{FieldOfView=70}):Play()
	end)
	task.spawn(function()
		local ring2=barrier.WindRing:Clone()
		ring2:SetPrimaryPartCFrame(ring2.PrimaryPart.CFrame*CFrame.Angles(0,math.rad(math.random(0,360)),0))
		local cloned2=ring2.Start:Clone();cloned2.Name="ClonedMesh";cloned2.Parent=barrier.CurrentTweens
		TweenService:Create(cloned2.Decal,TweenInfo.new(0.2,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut),{Transparency=0.9}):Play()
		TweenService:Create(cloned2,TweenInfo.new(5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=ring2.End2.Size,CFrame=ring2.End2.CFrame}):Play()
		TweenService:Create(cloned2.Mesh,TweenInfo.new(5,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Scale=ring2.End2.Mesh.Scale}):Play()
		task.wait(0.2)
		TweenService:Create(cloned2.Decal,TweenInfo.new(5,Enum.EasingStyle.Cubic,Enum.EasingDirection.Out),{Transparency=1}):Play()
		task.wait(5.2);cloned2:Destroy()
	end)
	local function spawnSphere2()
		local s=Random.new():NextNumber(55,50)
		local sc=sphere:Clone();sc.Name="Cloned";sc.Transparency=0.01
		sc.Material=Enum.Material.Neon;sc.Color=Color3.fromRGB(84,150,194);sc.Parent=barrier.CurrentTweens
		TweenService:Create(sc,TweenInfo.new(0.2,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=Vector3.new(s,s,s),Transparency=1}):Play()
		task.wait(0.2);sc:Destroy()
	end
	for _=1,5 do spawn(spawnSphere2);task.wait(0.065) end
end)
end

if id:match("12447707844") then
track:AdjustWeight(-9999999,0)
task.spawn(function()
local masteryVFX=Gojo:FindFirstChild("Mastery",true)
if masteryVFX then masteryVFX=masteryVFX:Clone() end
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=2
s.SoundId="rbxassetid://117141478660865";s:Destroy()
end)
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=3
s.SoundId="rbxassetid://9113330882";s:Destroy()
end)
local awakAnim=LoadAnimation(animator,18897551628)
awakAnim.Priority=Enum.AnimationPriority.Action4;awakAnim:Play();awakAnim:AdjustSpeed(0.4)
task.delay(1,function() awakAnim:AdjustSpeed(1) end)
if masteryVFX then
masteryVFX.Parent=GetThrown()
local w=Instance.new("Weld",masteryVFX);w.Part0=masteryVFX;w.Part1=hrp
EmitAll(masteryVFX,1)
game.Debris:AddItem(masteryVFX,5)
end
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"LET'S GET...")
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"...A LITTLE CRAZY.")
end)
end
if id:match("10468665991") then
StopAllAnims();track:AdjustWeight(-9999999,0)
if humanoid.FloorMaterial==Enum.Material.Air then

KJDialogue({mkKJText("Aka — Air Variant", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
local originalCF=hrp.CFrame
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end
local airAnim=LoadAnimation(animator,15090032390);airAnim:Play();airAnim.Priority=Enum.AnimationPriority.Action4
airAnim.TimePosition=2;airAnim:AdjustSpeed(0)
local rr=Gojo:FindFirstChild("ReversalRed",true)
if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
task.wait(0.3)
hrp.CFrame=originalCF
task.delay(0.5,function() airAnim:Stop(0.4) end)
elseif currentMoveset == 3 then

KJDialogue({mkKJText("Cursed Technique: Red", 255, 60, 60, true, false)}, GOJO_FACE)
local oldClockTime = game.Lighting.ClockTime
local oldBrightness = game.Lighting.Brightness
TweenService:Create(game.Lighting,TweenInfo.new(0.5),{ClockTime=0,Brightness=0.5}):Play()
local sndCT=Instance.new("Sound",hrp);sndCT.SoundId="rbxassetid://80108284073978";sndCT.Volume=5;sndCT:Play()
game.Debris:AddItem(sndCT,10)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,13073745835);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
task.delay(0.7,function()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.3,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end
task.delay(4,function()
TweenService:Create(game.Lighting,TweenInfo.new(1),{ClockTime=oldClockTime,Brightness=oldBrightness}):Play()
end)
elseif currentMoveset == 2 then

KJDialogue({mkKJText("Black Flash!", 0, 80, 255, true, true)}, GOJO_FACE)
task.spawn(function()
if humanoid.FloorMaterial==Enum.Material.Air then

	local airAnim=LoadAnimation(animator,13146710762)
	airAnim.Priority=Enum.AnimationPriority.Action4
	airAnim:Play();airAnim:AdjustSpeed(2)
	hrp.Anchored=true
	local aimConn=RunService.RenderStepped:Connect(function()
		local camCF=workspace.CurrentCamera.CFrame
		hrp.CFrame=CFrame.lookAt(hrp.Position,hrp.Position+camCF.LookVector)
	end)
	local rr=Gojo:FindFirstChild("ReversalRed",true)
	if rr then
		local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
		local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
		local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
		local leftArm=character:FindFirstChild("Left Arm")
		if blastCharge and blast and blastShort and leftArm then
			blastCharge.Parent=GetThrown()
			local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
			TweenService:Create(blastCharge,TweenInfo.new(0.7,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
			EmitAll(blastCharge,1)
			task.delay(0.7,function()
				aimConn:Disconnect();hrp.Anchored=false;airAnim:Stop(0.4)
				PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
				blastCharge:Destroy()
				blast.Parent=GetThrown();blastShort.Parent=GetThrown()
				blastShort.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
				blast.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
				EmitAll(blastShort,1);EmitAll(blast,1)
				game.Debris:AddItem(blastShort,3);game.Debris:AddItem(blast,3)
			end)
		else
			task.delay(0.7,function() aimConn:Disconnect();hrp.Anchored=false end)
		end
	end

	pcall(function()
		local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://99706780123614")[1] end)
		if not ok or not vfx then return end
		vfx.Parent=workspace
		if vfx:IsA("Model") then
			if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
			vfx:PivotTo(hrp.CFrame*CFrame.new(0,0,-5))
		else vfx.CFrame=hrp.CFrame*CFrame.new(0,0,-5) end
		for _,v in pairs(vfx:GetDescendants()) do
			if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
				task.delay(2,function() if v then v.Enabled=false end end)
			end
		end
		game.Debris:AddItem(vfx,4)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
else

	local newAnim=LoadAnimation(animator,140164642047188)
	newAnim.Priority=Enum.AnimationPriority.Action4
	newAnim:Play();newAnim:AdjustSpeed(0.1);newAnim.TimePosition=6.9;newAnim:AdjustSpeed(0.9)
	local rightArm=character:FindFirstChild("Right Arm")
	pcall(function()
		local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
		att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
		att.Parent=rightArm;att.Position=Vector3.new(0,-1.13,0)
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local L=game.ReplicatedStorage.Emotes.redEnergy;local clones={}
		for i=1,2 do
			local clone=L:Clone();clone.Parent=rightArm
			clone.CFrame=rightArm.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
			local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArm;weld.Part1=clone
			for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
			table.insert(clones,clone)
		end
		task.delay(1.5,function() for _,c in ipairs(clones) do if c and c.Parent then c:Destroy() end end end)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
end
end)
else

KJDialogue({mkKJText("Aka", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if not rr then return end
local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
local leftArm=character:FindFirstChild("Left Arm")
if not(blastCharge and blast and blastShort and leftArm) then return end
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,14498295360)
anim.Priority=Enum.AnimationPriority.Action4;anim:Play();anim:AdjustSpeed(3)
task.delay(0.2,function() anim:AdjustSpeed(1) end)
blastCharge.Parent=GetThrown()
local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
TweenService:Create(blastCharge,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
EmitAll(blastCharge,1)
pcall(function()
local ce=game.ReplicatedStorage.Emotes.cursedEnergy:Clone()
ce.Parent=leftArm;ce.CFrame=leftArm.CFrame*CFrame.new(0,-0.8,0);ce.Anchored=false
local wce=Instance.new("WeldConstraint");wce.Parent=ce;wce.Part0=leftArm;wce.Part1=ce
for _,c in ipairs(ce:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(3);c.Enabled=true end end
game.Debris:AddItem(ce,1.5)
end)
task.delay(0.8,function()
blastCharge:Destroy()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.2,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1)
game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end

if id:match("10471336737") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16310343179);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
anim:AdjustSpeed(0)
task.wait(0.05)
local jumpTo=math.max(0,anim.Length-1)
anim.TimePosition=jumpTo
anim:AdjustSpeed(1)

elseif id:match("10471336737") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Knee Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16944345619);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end

if id:match("12510170988") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Reversal Beatdown", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
local animRT=LoadAnimation(animator,18459183268);animRT:Play();animRT.Priority=Enum.AnimationPriority.Action4

task.spawn(function()
task.wait(0.6)
local closestDist=math.huge;local closestHRP=nil;local closestHum=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
local tHum=p.Character:FindFirstChildOfClass("Humanoid")
if tHRP and tHum then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=tHum end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=obj end end
end
end
end
if not closestHRP or not closestHum then return end

local waited=0
repeat task.wait(0.1);waited=waited+0.1 until closestHum.FloorMaterial==Enum.Material.Air or waited>=2
if closestHum.FloorMaterial~=Enum.Material.Air then return end

hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3)
animRT:Stop(0.2)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)

local rightArmFB=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmFB;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesFB={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmFB
clone.CFrame=rightArmFB.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmFB;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesFB,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesFB) do if c and c.Parent then c:Destroy() end end end)
end)

local placaFB=Instance.new("Part")
placaFB.Size=Vector3.new(10,10,0.1);placaFB.CanCollide=false;placaFB.Anchored=true;placaFB.Transparency=1
placaFB.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaFB.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaFB);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaFB,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaFB,2)

local fbAnim=LoadAnimation(animator,16310343179)
fbAnim.Priority=Enum.AnimationPriority.Action4;fbAnim:Play()
fbAnim:AdjustSpeed(0);task.wait(0.05)
local jumpTo=math.max(0,fbAnim.Length-1);fbAnim.TimePosition=jumpTo
fbAnim:AdjustSpeed(1)
end)

elseif id:match("12510170988") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Skull Cracker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,18179181663);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end
if id:match("10466974800") then
StopAllAnims();track:AdjustWeight(-9999999,0)

local wallAnim=LoadAnimation(animator,12534735382)
wallAnim.Priority=Enum.AnimationPriority.Action4;wallAnim:Play()

local limitlessAnim=LoadAnimation(animator,13560306510)
limitlessAnim.Priority=Enum.AnimationPriority.Action4;limitlessAnim:Play();limitlessAnim:AdjustSpeed(2.7)
task.delay(1,function() limitlessAnim:Stop(0.2) end)

task.spawn(function()
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if not closestHRP then return end
local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://102185762902096")[1] end)
if not ok or not vfx then return end
vfx.Parent=workspace
if vfx:IsA("Model") then
if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
vfx:PivotTo(closestHRP.CFrame)
else vfx.CFrame=closestHRP.CFrame end
for _,v in pairs(vfx:GetDescendants()) do
if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
task.delay(0.3,function() if v then v.Enabled=false end end)
end
end
game.Debris:AddItem(vfx,4)
end)
end
if id:match("10471336737") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local variant=math.random(1,3)
if variant==1 then local a=LoadAnimation(animator,18440389930);a:Play(0.2);a.TimePosition=1.2;task.delay(0.6,function() a:Stop(0.4) end)
elseif variant==2 then local a=LoadAnimation(animator,18181348446);a:Play()
elseif variant==3 then

KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end

local tpVFX=game.ReplicatedStorage:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources.KJEffects:FindFirstChild("tpthing")
if tpVFX then
local v=GetAsset(tpVFX,{Parent=character:FindFirstChild("Torso") or hrp});pcall(function() v.Enabled=true;v:Emit(20) end);game.Debris:AddItem(v,2)
end

local rightArmV3=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmV3;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesV3={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmV3
clone.CFrame=rightArmV3.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmV3;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesV3,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesV3) do if c and c.Parent then c:Destroy() end end end)
end)

local placaV3=Instance.new("Part")
placaV3.Size=Vector3.new(10,10,0.1);placaV3.CanCollide=false;placaV3.Anchored=true;placaV3.Transparency=1
placaV3.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaV3.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaV3);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaV3,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaV3,2)

local fbAnimV3=LoadAnimation(animator,16310343179)
fbAnimV3.Priority=Enum.AnimationPriority.Action4;fbAnimV3:Play()
fbAnimV3:AdjustSpeed(0);task.wait(0.05)
fbAnimV3.TimePosition=math.max(0,fbAnimV3.Length-1);fbAnimV3:AdjustSpeed(1)
end
end
if id:match("12510170988") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local slamAnim=LoadAnimation(animator,18897119503);slamAnim:Play();task.wait();slamAnim.TimePosition=1.5
local slamFX=Gojo:FindFirstChild("ShatteringSlam",true)
if slamFX and slamFX:FindFirstChild("Slam") then
local slamClone=slamFX.Slam:Clone()
task.delay(0.65,function()
slamClone.Parent=GetThrown();slamClone.CFrame=hrp.CFrame*CFrame.new(0,-2.5,0)
for _,desc in pairs(slamClone:GetDescendants()) do
if desc:IsA("ParticleEmitter") and not desc.Name:match("Crack1") then
if desc.FlipbookMode~=Enum.ParticleFlipbookMode.OneShot then desc:Emit(1) end
end
end
game.Debris:AddItem(slamClone,3)
end)
end
task.spawn(function()

task.wait(math.max(0, (slamAnim.Length or 3) - 2))

if math.random(1,2) == 1 then
KJDialogue({mkKJText("BLACK FLASH!!", 0, 80, 255, true, true)}, GOJO_FACE)

local bfAnim=LoadAnimation(animator,104956990421479);bfAnim:Play();bfAnim.Priority=Enum.AnimationPriority.Action4
task.delay(2,function() bfAnim:Stop(0.4) end)

local bfEffect=Gojo:FindFirstChild("BlackFlashWhiff",true)
if bfEffect then
local clone=bfEffect:Clone();clone.Parent=GetThrown();clone.CFrame=hrp.CFrame*CFrame.new(0,0,-2)
for _,v in pairs(clone:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(35) end end
local sndBF=Instance.new("Sound",hrp);sndBF.SoundId="rbxassetid://7867646102";sndBF.Volume=5;sndBF:Play()
game.Debris:AddItem(clone,2);game.Debris:AddItem(sndBF,3)
end
end
end)
end
if id:match("11365563255") then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Hollow Technique: Purple", 140, 0, 255, true, true)}, GOJO_FACE)
task.spawn(function()

if humanoid.FloorMaterial==Enum.Material.Air then
local LB=Gojo:FindFirstChild("LapseBlue",true)
local Maximum=LB and LB:FindFirstChild("Maximum")
local airAnim=LoadAnimation(animator,15125307874)
airAnim.Priority=Enum.AnimationPriority.Action4;airAnim.Looped=true;airAnim:Play()
local orbs={}
if Maximum then
for i=1,2 do
local orb=Maximum:Clone()
orb.Parent=GetThrown()
orb.Anchored=true
for _,v in pairs(orb:GetDescendants()) do
if v:IsA("ParticleEmitter") then v.Enabled=true
elseif v:IsA("Beam") then v.Enabled=true end
end
table.insert(orbs,orb)
end
end
local orbitAngle=0
local orbitRadius=6
local orbitConn=RunService.RenderStepped:Connect(function(dt)
orbitAngle=orbitAngle+dt*90
orbitRadius=math.min(orbitRadius+dt*2,40)
local rad=math.rad(orbitAngle)
if orbs[1] and orbs[1].Parent then
orbs[1].CFrame=hrp.CFrame*CFrame.new(math.cos(rad)*orbitRadius,1,math.sin(rad)*orbitRadius)
end
if orbs[2] and orbs[2].Parent then
local rad2=rad+math.pi
orbs[2].CFrame=hrp.CFrame*CFrame.new(math.cos(rad2)*orbitRadius,1,math.sin(rad2)*orbitRadius)
end
end)
track.Stopped:Wait()
orbitConn:Disconnect()
airAnim:Stop(0.3)
for _,orb in pairs(orbs) do
if orb and orb.Parent then
for _,v in pairs(orb:GetDescendants()) do
if v:IsA("ParticleEmitter") then v.Enabled=false end
if v:IsA("Beam") then TweenService:Create(v,TweenInfo.new(0.3),{Width0=0,Width1=0}):Play() end
end
game.Debris:AddItem(orb,0.3)
end
end
return
end

local v961=humanoid
for _,t in pairs(v961:GetPlayingAnimationTracks()) do t:Stop() end
local v966=Instance.new("Animation");v966.AnimationId="rbxassetid://15503060232"
local v967=v961:LoadAnimation(v966);v967:Play();v967:AdjustSpeed(0.1);v967.TimePosition=3.6;v967:AdjustSpeed(0.5)

TweenService:Create(humanoid,TweenInfo.new(3,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{HipHeight=35}):Play()

coroutine.wrap(function()
local vu973=hrp
local vu974;pcall(function() vu974=game:GetObjects("rbxassetid://88255598029067")[1] end)
if vu974 then
vu974.Parent=workspace;vu974.CanCollide=false;vu974.Anchored=true
local v975=vu973.CFrame.LookVector*-3;vu974.Position=vu973.Position+v975
local vu976=vu973.CFrame.UpVector*5
local vu977=2.5;local vu978=28
local vu979=3*math.pi/vu977;local vu980=tick();local vu981
vu981=RunService.Heartbeat:Connect(function()
local v982=tick()-vu980;local v983=vu979*v982
local v984=Vector3.new(math.cos(v983)*vu978,0,math.sin(v983)*vu978)
vu974.Position=vu973.Position+v984+vu976
if vu977<=v982 then
vu981:Disconnect()
local v985=vu973.Position+vu973.CFrame.RightVector*-20+vu973.CFrame.UpVector*25
local v986=TweenService:Create(vu974,TweenInfo.new(1.4,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=v985})
v986:Play()
v986.Completed:Connect(function()
local v987=vu973.Position+vu973.CFrame.UpVector*25
local v988=TweenService:Create(vu974,TweenInfo.new(1,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=v987})
v988:Play()
v988.Completed:Connect(function() task.wait(0.1);vu974:Destroy() end)
end)
end
end)
end
end)()

task.wait(1)
coroutine.wrap(function()
local vu992=hrp
local vu993;pcall(function() vu993=game:GetObjects("rbxassetid://113501459524017")[1] end)
if vu993 then
vu993.Parent=workspace;vu993.CanCollide=false;vu993.Anchored=true
local v994=vu992.CFrame.LookVector*-3;vu993.Position=vu992.Position+v994
local vu995=1.5;local vu996=28
local vu997=2*math.pi/vu995;local vu998=tick();local vu999
vu999=RunService.Heartbeat:Connect(function()
local v1000=tick()-vu998;local v1001=vu997*v1000
local v1002=Vector3.new(math.cos(v1001)*vu996,0,math.sin(v1001)*vu996)
vu993.Position=vu992.Position+v1002
if vu995<=v1000 then
vu999:Disconnect()
local v1003=vu992.Position+vu992.CFrame.RightVector*20+vu992.CFrame.UpVector*25
local v1004=TweenService:Create(vu993,TweenInfo.new(1.4,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=v1003})
v1004:Play()
v1004.Completed:Connect(function()
local v1005=vu992.Position+vu992.CFrame.UpVector*25
local v1006=TweenService:Create(vu993,TweenInfo.new(1,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Position=v1005})
v1006:Play()
v1006.Completed:Connect(function() task.wait(0.1);vu993:Destroy() end)
end)
end
end)
end
end)()

task.wait(2.7)
for _,t in pairs(humanoid:GetPlayingAnimationTracks()) do t:Stop() end
local v1012=Instance.new("Animation");v1012.AnimationId="rbxassetid://73949048256257"
local v1013=humanoid:LoadAnimation(v1012);v1013:Play();v1013:AdjustSpeed(0.1);v1013.TimePosition=9.9;v1013:AdjustSpeed(1)
task.wait(2.7);v1013:Stop()

task.wait(0.55)
coroutine.wrap(function()
local v1016=hrp
local v1017;pcall(function() v1017=game:GetObjects("rbxassetid://92469534208614")[1] end)
if v1017 then
v1017.Parent=workspace;v1017.CanCollide=false;v1017.Anchored=true
v1017.Position=v1016.Position+v1016.CFrame.UpVector*25

local pg=game.Players.LocalPlayer:WaitForChild("PlayerGui")
local gui=Instance.new("ScreenGui",pg);gui.ResetOnSpawn=false
local fr=Instance.new("Frame",gui);fr.Size=UDim2.new(2,0,2,0);fr.Position=UDim2.new(0,0,-0.15,0)
fr.BackgroundColor3=Color3.fromRGB(255,255,255);fr.BackgroundTransparency=1
local ts=game:GetService("TweenService")
task.wait(1)
ts:Create(fr,TweenInfo.new(0.47,Enum.EasingStyle.Linear),{BackgroundTransparency=0}):Play()
task.wait(0.47+0.8)
ts:Create(fr,TweenInfo.new(0.7,Enum.EasingStyle.Linear),{BackgroundTransparency=1}):Play()
task.wait(0.7);gui:Destroy()

task.wait(1.2-0.47-0.8-0.7)
pcall(function()
local att1=game.ReplicatedStorage.Resources.KJEffects.DropkickExtra.firstHit.Attachment:Clone()
att1.Parent=hrp;att1.CFrame=att1.CFrame*CFrame.new(0,20,0)
for _,p in ipairs(att1:GetChildren()) do
if p:IsA("ParticleEmitter") then p.Color=ColorSequence.new(Color3.fromRGB(35,0,255));p.Size=NumberSequence.new(100);p.Speed=NumberRange.new(0.001);p:Emit(4) end
end
local att2=game.ReplicatedStorage.Resources.KJEffects.DropkickExtra.firstHit.Attachment:Clone()
att2.Parent=hrp;att2.CFrame=att2.CFrame*CFrame.new(0,20,0)
for _,p in ipairs(att2:GetChildren()) do
if p:IsA("ParticleEmitter") then p.Color=ColorSequence.new(Color3.fromRGB(70,0,125));p.Size=NumberSequence.new(150);p.Speed=NumberRange.new(0.001);p:Emit(3) end
end
local att3=game.ReplicatedStorage.Resources.CrabBeam.Explo.Explo.Attachment:Clone()
att3.Parent=hrp;att3.CFrame=att3.CFrame*CFrame.new(0,20,0)
for _,p in ipairs(att3:GetChildren()) do
if p:IsA("ParticleEmitter") then p.Color=ColorSequence.new(Color3.fromRGB(125,0,255));p.Speed=NumberRange.new(0.8);p:Emit(1.5) end
end
end)
v1017:Destroy()
task.wait(0.6)
humanoid.HipHeight=0
end
end)()
end)
end
if id:match("12447707844") then
track:AdjustWeight(-9999999,0)
task.spawn(function()
local masteryVFX=Gojo:FindFirstChild("Mastery",true)
if masteryVFX then masteryVFX=masteryVFX:Clone() end
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=2
s.SoundId="rbxassetid://117141478660865";s:Destroy()
end)
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=3
s.SoundId="rbxassetid://9113330882";s:Destroy()
end)
local awakAnim=LoadAnimation(animator,18897551628)
awakAnim.Priority=Enum.AnimationPriority.Action4;awakAnim:Play();awakAnim:AdjustSpeed(0.4)
task.delay(1,function() awakAnim:AdjustSpeed(1) end)
if masteryVFX then
masteryVFX.Parent=GetThrown()
local w=Instance.new("Weld",masteryVFX);w.Part0=masteryVFX;w.Part1=hrp
EmitAll(masteryVFX,1)
game.Debris:AddItem(masteryVFX,5)
end
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"LET'S GET...")
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"...A LITTLE CRAZY.")
end)
end
if id:match("10468665991") then
StopAllAnims();track:AdjustWeight(-9999999,0)
if humanoid.FloorMaterial==Enum.Material.Air then

KJDialogue({mkKJText("Aka — Air Variant", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
local originalCF=hrp.CFrame
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end
local airAnim=LoadAnimation(animator,15090032390);airAnim:Play();airAnim.Priority=Enum.AnimationPriority.Action4
airAnim.TimePosition=2;airAnim:AdjustSpeed(0)
local rr=Gojo:FindFirstChild("ReversalRed",true)
if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
task.wait(0.3)
hrp.CFrame=originalCF
task.delay(0.5,function() airAnim:Stop(0.4) end)
elseif currentMoveset == 3 then

KJDialogue({mkKJText("Cursed Technique: Red", 255, 60, 60, true, false)}, GOJO_FACE)
local oldClockTime = game.Lighting.ClockTime
local oldBrightness = game.Lighting.Brightness
TweenService:Create(game.Lighting,TweenInfo.new(0.5),{ClockTime=0,Brightness=0.5}):Play()
local sndCT=Instance.new("Sound",hrp);sndCT.SoundId="rbxassetid://80108284073978";sndCT.Volume=5;sndCT:Play()
game.Debris:AddItem(sndCT,10)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,13073745835);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
task.delay(0.7,function()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.3,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end
task.delay(4,function()
TweenService:Create(game.Lighting,TweenInfo.new(1),{ClockTime=oldClockTime,Brightness=oldBrightness}):Play()
end)
elseif currentMoveset == 2 then

KJDialogue({mkKJText("Black Flash!", 0, 80, 255, true, true)}, GOJO_FACE)
task.spawn(function()
if humanoid.FloorMaterial==Enum.Material.Air then

	local airAnim=LoadAnimation(animator,13146710762)
	airAnim.Priority=Enum.AnimationPriority.Action4
	airAnim:Play();airAnim:AdjustSpeed(2)
	hrp.Anchored=true
	local aimConn=RunService.RenderStepped:Connect(function()
		local camCF=workspace.CurrentCamera.CFrame
		hrp.CFrame=CFrame.lookAt(hrp.Position,hrp.Position+camCF.LookVector)
	end)
	local rr=Gojo:FindFirstChild("ReversalRed",true)
	if rr then
		local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
		local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
		local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
		local leftArm=character:FindFirstChild("Left Arm")
		if blastCharge and blast and blastShort and leftArm then
			blastCharge.Parent=GetThrown()
			local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
			TweenService:Create(blastCharge,TweenInfo.new(0.7,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
			EmitAll(blastCharge,1)
			task.delay(0.7,function()
				aimConn:Disconnect();hrp.Anchored=false;airAnim:Stop(0.4)
				PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
				blastCharge:Destroy()
				blast.Parent=GetThrown();blastShort.Parent=GetThrown()
				blastShort.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
				blast.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
				EmitAll(blastShort,1);EmitAll(blast,1)
				game.Debris:AddItem(blastShort,3);game.Debris:AddItem(blast,3)
			end)
		else
			task.delay(0.7,function() aimConn:Disconnect();hrp.Anchored=false end)
		end
	end

	pcall(function()
		local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://99706780123614")[1] end)
		if not ok or not vfx then return end
		vfx.Parent=workspace
		if vfx:IsA("Model") then
			if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
			vfx:PivotTo(hrp.CFrame*CFrame.new(0,0,-5))
		else vfx.CFrame=hrp.CFrame*CFrame.new(0,0,-5) end
		for _,v in pairs(vfx:GetDescendants()) do
			if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
				task.delay(2,function() if v then v.Enabled=false end end)
			end
		end
		game.Debris:AddItem(vfx,4)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
else

	local newAnim=LoadAnimation(animator,140164642047188)
	newAnim.Priority=Enum.AnimationPriority.Action4
	newAnim:Play();newAnim:AdjustSpeed(0.1);newAnim.TimePosition=6.9;newAnim:AdjustSpeed(0.9)
	local rightArm=character:FindFirstChild("Right Arm")
	pcall(function()
		local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
		att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
		att.Parent=rightArm;att.Position=Vector3.new(0,-1.13,0)
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local L=game.ReplicatedStorage.Emotes.redEnergy;local clones={}
		for i=1,2 do
			local clone=L:Clone();clone.Parent=rightArm
			clone.CFrame=rightArm.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
			local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArm;weld.Part1=clone
			for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
			table.insert(clones,clone)
		end
		task.delay(1.5,function() for _,c in ipairs(clones) do if c and c.Parent then c:Destroy() end end end)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
end
end)
else

KJDialogue({mkKJText("Aka", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if not rr then return end
local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
local leftArm=character:FindFirstChild("Left Arm")
if not(blastCharge and blast and blastShort and leftArm) then return end
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,14498295360)
anim.Priority=Enum.AnimationPriority.Action4;anim:Play();anim:AdjustSpeed(3)
task.delay(0.2,function() anim:AdjustSpeed(1) end)
blastCharge.Parent=GetThrown()
local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
TweenService:Create(blastCharge,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
EmitAll(blastCharge,1)
pcall(function()
local ce=game.ReplicatedStorage.Emotes.cursedEnergy:Clone()
ce.Parent=leftArm;ce.CFrame=leftArm.CFrame*CFrame.new(0,-0.8,0);ce.Anchored=false
local wce=Instance.new("WeldConstraint");wce.Parent=ce;wce.Part0=leftArm;wce.Part1=ce
for _,c in ipairs(ce:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(3);c.Enabled=true end end
game.Debris:AddItem(ce,1.5)
end)
task.delay(0.8,function()
blastCharge:Destroy()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.2,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1)
game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end

if id:match("10471336737") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16310343179);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
anim:AdjustSpeed(0)
task.wait(0.05)
local jumpTo=math.max(0,anim.Length-1)
anim.TimePosition=jumpTo
anim:AdjustSpeed(1)

elseif id:match("10471336737") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Knee Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16944345619);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end

if id:match("12510170988") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Reversal Beatdown", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
local animRT=LoadAnimation(animator,18459183268);animRT:Play();animRT.Priority=Enum.AnimationPriority.Action4

task.spawn(function()
task.wait(0.6)
local closestDist=math.huge;local closestHRP=nil;local closestHum=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
local tHum=p.Character:FindFirstChildOfClass("Humanoid")
if tHRP and tHum then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=tHum end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=obj end end
end
end
end
if not closestHRP or not closestHum then return end

local waited=0
repeat task.wait(0.1);waited=waited+0.1 until closestHum.FloorMaterial==Enum.Material.Air or waited>=2
if closestHum.FloorMaterial~=Enum.Material.Air then return end

hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3)
animRT:Stop(0.2)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)

local rightArmFB=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmFB;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesFB={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmFB
clone.CFrame=rightArmFB.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmFB;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesFB,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesFB) do if c and c.Parent then c:Destroy() end end end)
end)

local placaFB=Instance.new("Part")
placaFB.Size=Vector3.new(10,10,0.1);placaFB.CanCollide=false;placaFB.Anchored=true;placaFB.Transparency=1
placaFB.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaFB.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaFB);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaFB,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaFB,2)

local fbAnim=LoadAnimation(animator,16310343179)
fbAnim.Priority=Enum.AnimationPriority.Action4;fbAnim:Play()
fbAnim:AdjustSpeed(0);task.wait(0.05)
local jumpTo=math.max(0,fbAnim.Length-1);fbAnim.TimePosition=jumpTo
fbAnim:AdjustSpeed(1)
end)

elseif id:match("12510170988") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Skull Cracker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,18179181663);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end
if id:match("10466974800") then
StopAllAnims();track:AdjustWeight(-9999999,0)

local wallAnim=LoadAnimation(animator,12534735382)
wallAnim.Priority=Enum.AnimationPriority.Action4;wallAnim:Play()

local limitlessAnim=LoadAnimation(animator,13560306510)
limitlessAnim.Priority=Enum.AnimationPriority.Action4;limitlessAnim:Play();limitlessAnim:AdjustSpeed(2.7)
task.delay(1,function() limitlessAnim:Stop(0.2) end)

task.spawn(function()
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if not closestHRP then return end
local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://102185762902096")[1] end)
if not ok or not vfx then return end
vfx.Parent=workspace
if vfx:IsA("Model") then
if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
vfx:PivotTo(closestHRP.CFrame)
else vfx.CFrame=closestHRP.CFrame end
for _,v in pairs(vfx:GetDescendants()) do
if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
task.delay(0.3,function() if v then v.Enabled=false end end)
end
end
game.Debris:AddItem(vfx,4)
end)
end
if id:match("10471336737") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local variant=math.random(1,3)
if variant==1 then local a=LoadAnimation(animator,18440389930);a:Play(0.2);a.TimePosition=1.2;task.delay(0.6,function() a:Stop(0.4) end)
elseif variant==2 then local a=LoadAnimation(animator,18181348446);a:Play()
elseif variant==3 then

KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end

local tpVFX=game.ReplicatedStorage:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources.KJEffects:FindFirstChild("tpthing")
if tpVFX then
local v=GetAsset(tpVFX,{Parent=character:FindFirstChild("Torso") or hrp});pcall(function() v.Enabled=true;v:Emit(20) end);game.Debris:AddItem(v,2)
end

local rightArmV3=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmV3;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesV3={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmV3
clone.CFrame=rightArmV3.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmV3;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesV3,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesV3) do if c and c.Parent then c:Destroy() end end end)
end)

local placaV3=Instance.new("Part")
placaV3.Size=Vector3.new(10,10,0.1);placaV3.CanCollide=false;placaV3.Anchored=true;placaV3.Transparency=1
placaV3.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaV3.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaV3);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaV3,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaV3,2)

local fbAnimV3=LoadAnimation(animator,16310343179)
fbAnimV3.Priority=Enum.AnimationPriority.Action4;fbAnimV3:Play()
fbAnimV3:AdjustSpeed(0);task.wait(0.05)
fbAnimV3.TimePosition=math.max(0,fbAnimV3.Length-1);fbAnimV3:AdjustSpeed(1)
end
end
if id:match("12510170988") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local slamAnim=LoadAnimation(animator,18897119503);slamAnim:Play();task.wait();slamAnim.TimePosition=1.5
local slamFX=Gojo:FindFirstChild("ShatteringSlam",true)
if slamFX and slamFX:FindFirstChild("Slam") then
local slamClone=slamFX.Slam:Clone()
task.delay(0.65,function()
slamClone.Parent=GetThrown();slamClone.CFrame=hrp.CFrame*CFrame.new(0,-2.5,0)
for _,desc in pairs(slamClone:GetDescendants()) do
if desc:IsA("ParticleEmitter") and not desc.Name:match("Crack1") then
if desc.FlipbookMode~=Enum.ParticleFlipbookMode.OneShot then desc:Emit(1) end
end
end
game.Debris:AddItem(slamClone,3)
end)
end
task.spawn(function()

task.wait(math.max(0, (slamAnim.Length or 3) - 2))

if math.random(1,2) == 1 then
KJDialogue({mkKJText("BLACK FLASH!!", 0, 80, 255, true, true)}, GOJO_FACE)

local bfAnim=LoadAnimation(animator,104956990421479);bfAnim:Play();bfAnim.Priority=Enum.AnimationPriority.Action4
task.delay(2,function() bfAnim:Stop(0.4) end)

local bfEffect=Gojo:FindFirstChild("BlackFlashWhiff",true)
if bfEffect then
local clone=bfEffect:Clone();clone.Parent=GetThrown();clone.CFrame=hrp.CFrame*CFrame.new(0,0,-2)
for _,v in pairs(clone:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(35) end end
local sndBF=Instance.new("Sound",hrp);sndBF.SoundId="rbxassetid://7867646102";sndBF.Volume=5;sndBF:Play()
game.Debris:AddItem(clone,2);game.Debris:AddItem(sndBF,3)
end
end
end)
end
if id:match("12983333733") then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("200% Purple", 80, 140, 255, true, true)}, GOJO_FACE)
task.spawn(function()

workspace.CurrentCamera:Destroy()
task.wait(0.2)

if humanoid.FloorMaterial==Enum.Material.Air then

track:AdjustWeight(-9999999,0)
spawn(function()
task.delay(6,function()
local v=Instance.new("Sound",hrp);v.PlayOnRemove=true;v.Volume=3
v.SoundId="rbxassetid://12982132685";v:Destroy()
end)
end)
local vu503=LoadAnimation(animator,78615192673057);vu503:Play()
task.delay(1,function() vu503:AdjustSpeed(0) end)
task.delay(2,function()
task.delay(0.5,function()
vu503:Stop(0.5)
local vu505=LoadAnimation(animator,18897534746);vu505:Play(0.5)
task.delay(1,function()
vu505:Stop(1)
LoadAnimation(animator,124645358602106):Play(1)
end)
end)
end)
task.delay(5.35,function()
local vu501=true
task.delay(1,function() vu501=false end)
local v507=Instance.new("Part",workspace);v507.Name="hi"
v507.CFrame=hrp.CFrame*CFrame.Angles(math.rad(-90),0,0)
v507.CanCollide=false;v507.Anchored=true;v507.Transparency=1
repeat task.wait();hrp.CFrame=v507.CFrame until not vu501
v507:Destroy()
hrp.Velocity=Vector3.new(0,0,0)
hrp.AssemblyLinearVelocity=Vector3.new(0,0,0)

local MaxTemplate=Gojo:FindFirstChild("HollowPurple",true)
local BlueSphere=MaxTemplate and MaxTemplate:FindFirstChild("BlueSphere",true) and MaxTemplate.Rig.BlueSphere.BlueSphere
local vu508
if BlueSphere then
local OrbitPivot=Instance.new("Part",workspace)
OrbitPivot.Size=Vector3.new(1,1,1);OrbitPivot.Transparency=1
OrbitPivot.CanCollide=false;OrbitPivot.Anchored=true
vu508=BlueSphere:Clone();vu508.Parent=workspace
if vu508:IsA("Model") then
vu508:MoveTo(OrbitPivot.Position)
for _,p in pairs(vu508:GetDescendants()) do
if p:IsA("BasePart") then
p.Anchored=false;p.CanCollide=false
local wc=Instance.new("WeldConstraint",p);wc.Part0=OrbitPivot;wc.Part1=p
elseif p:IsA("ParticleEmitter") then p.Enabled=true
end
end
else
vu508.Anchored=true;vu508.CanCollide=false
end
for _,v in pairs(vu508:GetDescendants()) do
if v:IsA("ParticleEmitter") and v.Parent and v.Parent.Name:match("Summon") then v:Emit(1)
elseif v:IsA("ParticleEmitter") then v.Enabled=true
elseif v:IsA("Beam") then v.Enabled=true end
end
local weld=Instance.new("Weld",vu508 and vu508:IsA("BasePart") and vu508 or OrbitPivot)
weld.Part0=OrbitPivot;weld.Part1=hrp;weld.C0=CFrame.new(-4,0,-4)
local orbitAngle=0
local orbitConn=RunService.RenderStepped:Connect(function(dt)
orbitAngle=orbitAngle+dt*90
local r=math.rad(orbitAngle)
OrbitPivot.CFrame=hrp.CFrame*CFrame.new(math.cos(r)*8,1,math.sin(r)*8)
end)
task.delay(2,function()
orbitConn:Disconnect()
local vu509=Instance.new("Weld",vu508 and vu508:IsA("BasePart") and vu508 or OrbitPivot)
vu509.Part0=vu508 and vu508:IsA("BasePart") and vu508 or OrbitPivot
vu509.Part1=hrp;vu509.C0=CFrame.new(-4,0,-4)
local RedTemplate=MaxTemplate.Rig.RedSphere.RedSphere
local vu515=GetAsset(RedTemplate,{Parent=GetThrown()})
local vu516=Instance.new("Weld",vu515);vu516.Part0=vu515;vu516.Part1=hrp;vu516.C0=CFrame.new(4,0,-4)
for _,v in pairs(vu515:GetDescendants()) do
if v:IsA("ParticleEmitter") and v.Parent and v.Parent.Name:match("Summon") then v:Emit(1)
elseif v:IsA("ParticleEmitter") then v.Enabled=true
elseif v:IsA("Beam") then v.Enabled=true end
end
task.delay(1,function()
TweenService:Create(vu516,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{C0=CFrame.new(15,0,-15)}):Play()
TweenService:Create(vu509,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{C0=CFrame.new(-15,0,-15)}):Play()
TweenService:Create(humanoid,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{HipHeight=45}):Play()
end)
task.delay(2,function()
local speedConn=RunService.RenderStepped:connect(function() humanoid.WalkSpeed=100 end)
TweenService:Create(vu516,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{C0=CFrame.new(0,0,-15)}):Play()
TweenService:Create(vu509,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{C0=CFrame.new(0,0,-15)}):Play()
game.Debris:AddItem(vu515,0.5);game.Debris:AddItem(vu508,0.5)
if OrbitPivot then game.Debris:AddItem(OrbitPivot,0.5) end
local vu522=GetAsset(MaxTemplate.Nuke.Merge,{Parent=GetThrown()})
local v523=Instance.new("Weld",vu522);v523.Part0=vu522;v523.Part1=hrp;v523.C0=CFrame.new(0,0,-15)
task.delay(0.45,function()
for _,v in pairs(vu522:GetDescendants()) do
if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount")) end
end
game.Debris:AddItem(vu522,1)
local vu529=GetAsset(MaxTemplate.Nuke.Second,{Parent=GetThrown()})
local v530=Instance.new("Weld",vu529);v530.Part0=vu529;v530.Part1=hrp;v530.C0=CFrame.new(0,0,-15)
for _,v in pairs(vu529:GetDescendants()) do
if v:IsA("ParticleEmitter") and not v:FindFirstAncestor("Summon") then v.Enabled=true end
end
task.delay(1.3,function()
local vu535=Instance.new("ColorCorrectionEffect",game.Lighting);vu535.Enabled=true
TweenService:Create(vu535,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Brightness=1}):Play()
game.Debris:AddItem(vu529,0.5)
local v536=GetAsset(MaxTemplate.Nuke.Nuke,{Parent=GetThrown()})
local v537=Instance.new("Weld",v536);v537.Part0=v536;v537.Part1=hrp;v537.C0=CFrame.new(0,0,-15)
for _,v in pairs(v536:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(5) end end
game.Debris:AddItem(v536,3)
task.delay(2,function()
TweenService:Create(vu535,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Brightness=0}):Play()
TweenService:Create(humanoid,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{HipHeight=0}):Play()
speedConn:Disconnect();game.Debris:AddItem(vu535,1)
end)
end)
end)
end)
end)
end

else

local vu508=GetAsset(Gojo:FindFirstChild("HollowPurple",true).Rig.BlueSphere.BlueSphere,{Parent=GetThrown()})
local vu509=Instance.new("Weld",vu508);vu509.Part0=vu508;vu509.Part1=hrp;vu509.C0=CFrame.new(-4,0,-4)
for _,v in pairs(vu508:GetDescendants()) do
if v:IsA("ParticleEmitter") and v.Parent and v.Parent.Name:match("Summon") then v:Emit(1)
elseif v:IsA("ParticleEmitter") then v.Enabled=true
elseif v:IsA("Beam") then v.Enabled=true end
end
local domAnim=LoadAnimation(animator,104956990421480);domAnim:Play();domAnim:AdjustSpeed(0.8)
task.delay(5,function()
domAnim:Stop();humanoid.HipHeight=1
local a2=LoadAnimation(animator,140145728452250);a2:Play()
task.delay(5,function() humanoid.HipHeight=0 end)
end)
PlaySound(hrp,"PurpleShoot.mp3",{Volume=3,PlayOnRemove=true,Duration=6})
local snd=Instance.new("Sound",hrp);snd.SoundId="rbxassetid://110474366254516";snd.Volume=4;snd:Play();game.Debris:AddItem(snd,10)
local domAnim2=LoadAnimation(animator,78615192673057);domAnim2:Play()
task.delay(1,function() domAnim2:AdjustSpeed(0) end)
task.delay(2,function()
task.delay(0.5,function()
domAnim2:Stop(0.5)
local a2=LoadAnimation(animator,18897534746);a2:Play(0.5)
task.delay(1,function() a2:Stop(1);LoadAnimation(animator,124645358602110):Play(1) end)
end)
end)
task.delay(2,function()
local vu515=GetAsset(Gojo:FindFirstChild("HollowPurple",true).Rig.RedSphere.RedSphere,{Parent=GetThrown()})
local vu516=Instance.new("Weld",vu515);vu516.Part0=vu515;vu516.Part1=hrp;vu516.C0=CFrame.new(4,0,-4)
for _,v in pairs(vu515:GetDescendants()) do
if v:IsA("ParticleEmitter") and v.Parent and v.Parent.Name:match("Summon") then v:Emit(1)
elseif v:IsA("ParticleEmitter") then v.Enabled=true
elseif v:IsA("Beam") then v.Enabled=true end
end
task.delay(1,function()
TweenService:Create(vu516,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{C0=CFrame.new(15,0,-15)}):Play()
TweenService:Create(vu509,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{C0=CFrame.new(-15,0,-15)}):Play()
TweenService:Create(humanoid,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{HipHeight=45}):Play()
end)
task.delay(2,function()
local speedConn=RunService.RenderStepped:connect(function() humanoid.WalkSpeed=100 end)
TweenService:Create(vu516,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{C0=CFrame.new(0,0,-15)}):Play()
TweenService:Create(vu509,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{C0=CFrame.new(0,0,-15)}):Play()
game.Debris:AddItem(vu515,0.5);game.Debris:AddItem(vu508,0.5)
local HP=Gojo:FindFirstChild("HollowPurple",true)
local vu522=GetAsset(HP.Nuke.Merge,{Parent=GetThrown()})
local v523=Instance.new("Weld",vu522);v523.Part0=vu522;v523.Part1=hrp;v523.C0=CFrame.new(0,0,-15)
task.delay(0.45,function()
for _,v in pairs(vu522:GetDescendants()) do
if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount")) end
end
game.Debris:AddItem(vu522,1)
local vu529=GetAsset(HP.Nuke.Second,{Parent=GetThrown()})
local v530=Instance.new("Weld",vu529);v530.Part0=vu529;v530.Part1=hrp;v530.C0=CFrame.new(0,0,-15)
for _,v in pairs(vu529:GetDescendants()) do
if v:IsA("ParticleEmitter") and not v:FindFirstAncestor("Summon") then v.Enabled=true end
end
task.delay(1.3,function()
local vu535=Instance.new("ColorCorrectionEffect",game.Lighting);vu535.Enabled=true
TweenService:Create(vu535,TweenInfo.new(0.5,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Brightness=1}):Play()
game.Debris:AddItem(vu529,0.5)
local v536=GetAsset(HP.Nuke.Nuke,{Parent=GetThrown()})
local v537=Instance.new("Weld",v536);v537.Part0=v536;v537.Part1=hrp;v537.C0=CFrame.new(0,0,-15)
for _,v in pairs(v536:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(5) end end
game.Debris:AddItem(v536,3)
task.delay(2,function()
TweenService:Create(vu535,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Brightness=0}):Play()
TweenService:Create(humanoid,TweenInfo.new(1,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{HipHeight=0}):Play()
speedConn:Disconnect();game.Debris:AddItem(vu535,1)
end)
end)
end)
end)
end
end)
end
if id:match("12447707844") then
track:AdjustWeight(-9999999,0)
task.spawn(function()
local masteryVFX=Gojo:FindFirstChild("Mastery",true)
if masteryVFX then masteryVFX=masteryVFX:Clone() end
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=2
s.SoundId="rbxassetid://117141478660865";s:Destroy()
end)
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=3
s.SoundId="rbxassetid://9113330882";s:Destroy()
end)
local awakAnim=LoadAnimation(animator,18897551628)
awakAnim.Priority=Enum.AnimationPriority.Action4;awakAnim:Play();awakAnim:AdjustSpeed(0.4)
task.delay(1,function() awakAnim:AdjustSpeed(1) end)
if masteryVFX then
masteryVFX.Parent=GetThrown()
local w=Instance.new("Weld",masteryVFX);w.Part0=masteryVFX;w.Part1=hrp
EmitAll(masteryVFX,1)
game.Debris:AddItem(masteryVFX,5)
end
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"LET'S GET...")
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"...A LITTLE CRAZY.")
end)
end
if id:match("10468665991") then
StopAllAnims();track:AdjustWeight(-9999999,0)
if humanoid.FloorMaterial==Enum.Material.Air then

KJDialogue({mkKJText("Aka — Air Variant", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
local originalCF=hrp.CFrame
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end
local airAnim=LoadAnimation(animator,15090032390);airAnim:Play();airAnim.Priority=Enum.AnimationPriority.Action4
airAnim.TimePosition=2;airAnim:AdjustSpeed(0)
local rr=Gojo:FindFirstChild("ReversalRed",true)
if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
task.wait(0.3)
hrp.CFrame=originalCF
task.delay(0.5,function() airAnim:Stop(0.4) end)
elseif currentMoveset == 3 then

KJDialogue({mkKJText("Cursed Technique: Red", 255, 60, 60, true, false)}, GOJO_FACE)
local oldClockTime = game.Lighting.ClockTime
local oldBrightness = game.Lighting.Brightness
TweenService:Create(game.Lighting,TweenInfo.new(0.5),{ClockTime=0,Brightness=0.5}):Play()
local sndCT=Instance.new("Sound",hrp);sndCT.SoundId="rbxassetid://80108284073978";sndCT.Volume=5;sndCT:Play()
game.Debris:AddItem(sndCT,10)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,13073745835);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
task.delay(0.7,function()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.3,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end
task.delay(4,function()
TweenService:Create(game.Lighting,TweenInfo.new(1),{ClockTime=oldClockTime,Brightness=oldBrightness}):Play()
end)
elseif currentMoveset == 2 then

KJDialogue({mkKJText("Black Flash!", 0, 80, 255, true, true)}, GOJO_FACE)
task.spawn(function()
if humanoid.FloorMaterial==Enum.Material.Air then

	local airAnim=LoadAnimation(animator,13146710762)
	airAnim.Priority=Enum.AnimationPriority.Action4
	airAnim:Play();airAnim:AdjustSpeed(2)
	hrp.Anchored=true
	local aimConn=RunService.RenderStepped:Connect(function()
		local camCF=workspace.CurrentCamera.CFrame
		hrp.CFrame=CFrame.lookAt(hrp.Position,hrp.Position+camCF.LookVector)
	end)
	local rr=Gojo:FindFirstChild("ReversalRed",true)
	if rr then
		local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
		local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
		local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
		local leftArm=character:FindFirstChild("Left Arm")
		if blastCharge and blast and blastShort and leftArm then
			blastCharge.Parent=GetThrown()
			local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
			TweenService:Create(blastCharge,TweenInfo.new(0.7,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
			EmitAll(blastCharge,1)
			task.delay(0.7,function()
				aimConn:Disconnect();hrp.Anchored=false;airAnim:Stop(0.4)
				PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
				blastCharge:Destroy()
				blast.Parent=GetThrown();blastShort.Parent=GetThrown()
				blastShort.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
				blast.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
				EmitAll(blastShort,1);EmitAll(blast,1)
				game.Debris:AddItem(blastShort,3);game.Debris:AddItem(blast,3)
			end)
		else
			task.delay(0.7,function() aimConn:Disconnect();hrp.Anchored=false end)
		end
	end

	pcall(function()
		local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://99706780123614")[1] end)
		if not ok or not vfx then return end
		vfx.Parent=workspace
		if vfx:IsA("Model") then
			if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
			vfx:PivotTo(hrp.CFrame*CFrame.new(0,0,-5))
		else vfx.CFrame=hrp.CFrame*CFrame.new(0,0,-5) end
		for _,v in pairs(vfx:GetDescendants()) do
			if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
				task.delay(2,function() if v then v.Enabled=false end end)
			end
		end
		game.Debris:AddItem(vfx,4)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
else

	local newAnim=LoadAnimation(animator,140164642047188)
	newAnim.Priority=Enum.AnimationPriority.Action4
	newAnim:Play();newAnim:AdjustSpeed(0.1);newAnim.TimePosition=6.9;newAnim:AdjustSpeed(0.9)
	local rightArm=character:FindFirstChild("Right Arm")
	pcall(function()
		local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
		att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
		att.Parent=rightArm;att.Position=Vector3.new(0,-1.13,0)
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local L=game.ReplicatedStorage.Emotes.redEnergy;local clones={}
		for i=1,2 do
			local clone=L:Clone();clone.Parent=rightArm
			clone.CFrame=rightArm.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
			local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArm;weld.Part1=clone
			for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
			table.insert(clones,clone)
		end
		task.delay(1.5,function() for _,c in ipairs(clones) do if c and c.Parent then c:Destroy() end end end)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
end
end)
else

KJDialogue({mkKJText("Aka", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if not rr then return end
local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
local leftArm=character:FindFirstChild("Left Arm")
if not(blastCharge and blast and blastShort and leftArm) then return end
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,14498295360)
anim.Priority=Enum.AnimationPriority.Action4;anim:Play();anim:AdjustSpeed(3)
task.delay(0.2,function() anim:AdjustSpeed(1) end)
blastCharge.Parent=GetThrown()
local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
TweenService:Create(blastCharge,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
EmitAll(blastCharge,1)
pcall(function()
local ce=game.ReplicatedStorage.Emotes.cursedEnergy:Clone()
ce.Parent=leftArm;ce.CFrame=leftArm.CFrame*CFrame.new(0,-0.8,0);ce.Anchored=false
local wce=Instance.new("WeldConstraint");wce.Parent=ce;wce.Part0=leftArm;wce.Part1=ce
for _,c in ipairs(ce:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(3);c.Enabled=true end end
game.Debris:AddItem(ce,1.5)
end)
task.delay(0.8,function()
blastCharge:Destroy()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.2,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1)
game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end

if id:match("10471336737") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16310343179);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
anim:AdjustSpeed(0)
task.wait(0.05)
local jumpTo=math.max(0,anim.Length-1)
anim.TimePosition=jumpTo
anim:AdjustSpeed(1)

elseif id:match("10471336737") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Knee Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16944345619);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end

if id:match("12510170988") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Reversal Beatdown", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
local animRT=LoadAnimation(animator,18459183268);animRT:Play();animRT.Priority=Enum.AnimationPriority.Action4

task.spawn(function()
task.wait(0.6)
local closestDist=math.huge;local closestHRP=nil;local closestHum=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
local tHum=p.Character:FindFirstChildOfClass("Humanoid")
if tHRP and tHum then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=tHum end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=obj end end
end
end
end
if not closestHRP or not closestHum then return end

local waited=0
repeat task.wait(0.1);waited=waited+0.1 until closestHum.FloorMaterial==Enum.Material.Air or waited>=2
if closestHum.FloorMaterial~=Enum.Material.Air then return end

hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3)
animRT:Stop(0.2)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)

local rightArmFB=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmFB;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesFB={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmFB
clone.CFrame=rightArmFB.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmFB;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesFB,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesFB) do if c and c.Parent then c:Destroy() end end end)
end)

local placaFB=Instance.new("Part")
placaFB.Size=Vector3.new(10,10,0.1);placaFB.CanCollide=false;placaFB.Anchored=true;placaFB.Transparency=1
placaFB.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaFB.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaFB);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaFB,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaFB,2)

local fbAnim=LoadAnimation(animator,16310343179)
fbAnim.Priority=Enum.AnimationPriority.Action4;fbAnim:Play()
fbAnim:AdjustSpeed(0);task.wait(0.05)
local jumpTo=math.max(0,fbAnim.Length-1);fbAnim.TimePosition=jumpTo
fbAnim:AdjustSpeed(1)
end)

elseif id:match("12510170988") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Skull Cracker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,18179181663);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end
if id:match("10466974800") then
StopAllAnims();track:AdjustWeight(-9999999,0)

local wallAnim=LoadAnimation(animator,12534735382)
wallAnim.Priority=Enum.AnimationPriority.Action4;wallAnim:Play()

local limitlessAnim=LoadAnimation(animator,13560306510)
limitlessAnim.Priority=Enum.AnimationPriority.Action4;limitlessAnim:Play();limitlessAnim:AdjustSpeed(2.7)
task.delay(1,function() limitlessAnim:Stop(0.2) end)

task.spawn(function()
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if not closestHRP then return end
local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://102185762902096")[1] end)
if not ok or not vfx then return end
vfx.Parent=workspace
if vfx:IsA("Model") then
if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
vfx:PivotTo(closestHRP.CFrame)
else vfx.CFrame=closestHRP.CFrame end
for _,v in pairs(vfx:GetDescendants()) do
if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
task.delay(0.3,function() if v then v.Enabled=false end end)
end
end
game.Debris:AddItem(vfx,4)
end)
end
if id:match("10471336737") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local variant=math.random(1,3)
if variant==1 then local a=LoadAnimation(animator,18440389930);a:Play(0.2);a.TimePosition=1.2;task.delay(0.6,function() a:Stop(0.4) end)
elseif variant==2 then local a=LoadAnimation(animator,18181348446);a:Play()
elseif variant==3 then

KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end

local tpVFX=game.ReplicatedStorage:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources.KJEffects:FindFirstChild("tpthing")
if tpVFX then
local v=GetAsset(tpVFX,{Parent=character:FindFirstChild("Torso") or hrp});pcall(function() v.Enabled=true;v:Emit(20) end);game.Debris:AddItem(v,2)
end

local rightArmV3=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmV3;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesV3={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmV3
clone.CFrame=rightArmV3.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmV3;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesV3,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesV3) do if c and c.Parent then c:Destroy() end end end)
end)

local placaV3=Instance.new("Part")
placaV3.Size=Vector3.new(10,10,0.1);placaV3.CanCollide=false;placaV3.Anchored=true;placaV3.Transparency=1
placaV3.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaV3.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaV3);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaV3,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaV3,2)

local fbAnimV3=LoadAnimation(animator,16310343179)
fbAnimV3.Priority=Enum.AnimationPriority.Action4;fbAnimV3:Play()
fbAnimV3:AdjustSpeed(0);task.wait(0.05)
fbAnimV3.TimePosition=math.max(0,fbAnimV3.Length-1);fbAnimV3:AdjustSpeed(1)
end
end
if id:match("12510170988") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local slamAnim=LoadAnimation(animator,18897119503);slamAnim:Play();task.wait();slamAnim.TimePosition=1.5
local slamFX=Gojo:FindFirstChild("ShatteringSlam",true)
if slamFX and slamFX:FindFirstChild("Slam") then
local slamClone=slamFX.Slam:Clone()
task.delay(0.65,function()
slamClone.Parent=GetThrown();slamClone.CFrame=hrp.CFrame*CFrame.new(0,-2.5,0)
for _,desc in pairs(slamClone:GetDescendants()) do
if desc:IsA("ParticleEmitter") and not desc.Name:match("Crack1") then
if desc.FlipbookMode~=Enum.ParticleFlipbookMode.OneShot then desc:Emit(1) end
end
end
game.Debris:AddItem(slamClone,3)
end)
end
task.spawn(function()

task.wait(math.max(0, (slamAnim.Length or 3) - 2))

if math.random(1,2) == 1 then
KJDialogue({mkKJText("BLACK FLASH!!", 0, 80, 255, true, true)}, GOJO_FACE)

local bfAnim=LoadAnimation(animator,104956990421479);bfAnim:Play();bfAnim.Priority=Enum.AnimationPriority.Action4
task.delay(2,function() bfAnim:Stop(0.4) end)

local bfEffect=Gojo:FindFirstChild("BlackFlashWhiff",true)
if bfEffect then
local clone=bfEffect:Clone();clone.Parent=GetThrown();clone.CFrame=hrp.CFrame*CFrame.new(0,0,-2)
for _,v in pairs(clone:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(35) end end
local sndBF=Instance.new("Sound",hrp);sndBF.SoundId="rbxassetid://7867646102";sndBF.Volume=5;sndBF:Play()
game.Debris:AddItem(clone,2);game.Debris:AddItem(sndBF,3)
end
end
end)
end
if id:match("12447707844") then
track:AdjustWeight(-9999999,0)
task.spawn(function()
local masteryVFX=Gojo:FindFirstChild("Mastery",true)
if masteryVFX then masteryVFX=masteryVFX:Clone() end
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=2
s.SoundId="rbxassetid://117141478660865";s:Destroy()
end)
spawn(function()
local s=Instance.new("Sound",hrp);s.PlayOnRemove=true;s.Volume=3
s.SoundId="rbxassetid://9113330882";s:Destroy()
end)
local awakAnim=LoadAnimation(animator,18897551628)
awakAnim.Priority=Enum.AnimationPriority.Action4;awakAnim:Play();awakAnim:AdjustSpeed(0.4)
task.delay(1,function() awakAnim:AdjustSpeed(1) end)
if masteryVFX then
masteryVFX.Parent=GetThrown()
local w=Instance.new("Weld",masteryVFX);w.Part0=masteryVFX;w.Part1=hrp
EmitAll(masteryVFX,1)
game.Debris:AddItem(masteryVFX,5)
end
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"LET'S GET...")
task.wait(0.5)
game:GetService("Chat"):Chat(character:FindFirstChild("Head") or hrp,"...A LITTLE CRAZY.")
end)
end
if id:match("10468665991") then
StopAllAnims();track:AdjustWeight(-9999999,0)
if humanoid.FloorMaterial==Enum.Material.Air then

KJDialogue({mkKJText("Aka — Air Variant", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
local originalCF=hrp.CFrame
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end
local airAnim=LoadAnimation(animator,15090032390);airAnim:Play();airAnim.Priority=Enum.AnimationPriority.Action4
airAnim.TimePosition=2;airAnim:AdjustSpeed(0)
local rr=Gojo:FindFirstChild("ReversalRed",true)
if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
task.wait(0.3)
hrp.CFrame=originalCF
task.delay(0.5,function() airAnim:Stop(0.4) end)
elseif currentMoveset == 3 then

KJDialogue({mkKJText("Cursed Technique: Red", 255, 60, 60, true, false)}, GOJO_FACE)
local oldClockTime = game.Lighting.ClockTime
local oldBrightness = game.Lighting.Brightness
TweenService:Create(game.Lighting,TweenInfo.new(0.5),{ClockTime=0,Brightness=0.5}):Play()
local sndCT=Instance.new("Sound",hrp);sndCT.SoundId="rbxassetid://80108284073978";sndCT.Volume=5;sndCT:Play()
game.Debris:AddItem(sndCT,10)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,13073745835);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
task.delay(0.7,function()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.3,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end
task.delay(4,function()
TweenService:Create(game.Lighting,TweenInfo.new(1),{ClockTime=oldClockTime,Brightness=oldBrightness}):Play()
end)
elseif currentMoveset == 2 then

KJDialogue({mkKJText("Black Flash!", 0, 80, 255, true, true)}, GOJO_FACE)
task.spawn(function()
if humanoid.FloorMaterial==Enum.Material.Air then

	local airAnim=LoadAnimation(animator,13146710762)
	airAnim.Priority=Enum.AnimationPriority.Action4
	airAnim:Play();airAnim:AdjustSpeed(2)
	hrp.Anchored=true
	local aimConn=RunService.RenderStepped:Connect(function()
		local camCF=workspace.CurrentCamera.CFrame
		hrp.CFrame=CFrame.lookAt(hrp.Position,hrp.Position+camCF.LookVector)
	end)
	local rr=Gojo:FindFirstChild("ReversalRed",true)
	if rr then
		local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
		local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
		local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
		local leftArm=character:FindFirstChild("Left Arm")
		if blastCharge and blast and blastShort and leftArm then
			blastCharge.Parent=GetThrown()
			local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
			TweenService:Create(blastCharge,TweenInfo.new(0.7,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
			EmitAll(blastCharge,1)
			task.delay(0.7,function()
				aimConn:Disconnect();hrp.Anchored=false;airAnim:Stop(0.4)
				PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
				blastCharge:Destroy()
				blast.Parent=GetThrown();blastShort.Parent=GetThrown()
				blastShort.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
				blast.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
				EmitAll(blastShort,1);EmitAll(blast,1)
				game.Debris:AddItem(blastShort,3);game.Debris:AddItem(blast,3)
			end)
		else
			task.delay(0.7,function() aimConn:Disconnect();hrp.Anchored=false end)
		end
	end

	pcall(function()
		local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://99706780123614")[1] end)
		if not ok or not vfx then return end
		vfx.Parent=workspace
		if vfx:IsA("Model") then
			if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
			vfx:PivotTo(hrp.CFrame*CFrame.new(0,0,-5))
		else vfx.CFrame=hrp.CFrame*CFrame.new(0,0,-5) end
		for _,v in pairs(vfx:GetDescendants()) do
			if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
				task.delay(2,function() if v then v.Enabled=false end end)
			end
		end
		game.Debris:AddItem(vfx,4)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
else

	local newAnim=LoadAnimation(animator,140164642047188)
	newAnim.Priority=Enum.AnimationPriority.Action4
	newAnim:Play();newAnim:AdjustSpeed(0.1);newAnim.TimePosition=6.9;newAnim:AdjustSpeed(0.9)
	local rightArm=character:FindFirstChild("Right Arm")
	pcall(function()
		local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
		att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
		att.Parent=rightArm;att.Position=Vector3.new(0,-1.13,0)
		for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
		game.Debris:AddItem(att,3)
	end)
	pcall(function()
		local L=game.ReplicatedStorage.Emotes.redEnergy;local clones={}
		for i=1,2 do
			local clone=L:Clone();clone.Parent=rightArm
			clone.CFrame=rightArm.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
			local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArm;weld.Part1=clone
			for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
			table.insert(clones,clone)
		end
		task.delay(1.5,function() for _,c in ipairs(clones) do if c and c.Parent then c:Destroy() end end end)
	end)

	local placa=Instance.new("Part")
	placa.Size=Vector3.new(10,10,0.1);placa.CanCollide=false;placa.Anchored=true;placa.Transparency=1
	placa.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placa.Parent=workspace
	for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
		local decal=Instance.new("Decal",placa);decal.Texture="rbxassetid://17702987052";decal.Face=face
	end
	TweenService:Create(placa,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
	game.Debris:AddItem(placa,2)
end
end)
else

KJDialogue({mkKJText("Aka", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if not rr then return end
local blastCharge=rr:FindFirstChild("BlastCharge") and rr.BlastCharge:Clone()
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
local leftArm=character:FindFirstChild("Left Arm")
if not(blastCharge and blast and blastShort and leftArm) then return end
PlaySound(hrp,"Jamada.MP3",{Volume=3})
local anim=LoadAnimation(animator,14498295360)
anim.Priority=Enum.AnimationPriority.Action4;anim:Play();anim:AdjustSpeed(3)
task.delay(0.2,function() anim:AdjustSpeed(1) end)
blastCharge.Parent=GetThrown()
local w=Instance.new("Weld",blastCharge);w.Part0=blastCharge;w.Part1=leftArm;w.C0=CFrame.new(0,2,0)
TweenService:Create(blastCharge,TweenInfo.new(0.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=0}):Play()
EmitAll(blastCharge,1)
pcall(function()
local ce=game.ReplicatedStorage.Emotes.cursedEnergy:Clone()
ce.Parent=leftArm;ce.CFrame=leftArm.CFrame*CFrame.new(0,-0.8,0);ce.Anchored=false
local wce=Instance.new("WeldConstraint");wce.Parent=ce;wce.Part0=leftArm;wce.Part1=ce
for _,c in ipairs(ce:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(3);c.Enabled=true end end
game.Debris:AddItem(ce,1.5)
end)
task.delay(0.8,function()
blastCharge:Destroy()
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
task.delay(0.2,function() pcall(function() anim:Stop(0.4) end) end)
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3)
blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1)
game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end)
end
end

if id:match("10471336737") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16310343179);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
anim:AdjustSpeed(0)
task.wait(0.05)
local jumpTo=math.max(0,anim.Length-1)
anim.TimePosition=jumpTo
anim:AdjustSpeed(1)

elseif id:match("10471336737") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Knee Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,16944345619);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end

if id:match("12510170988") and currentMoveset == 2 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Reversal Beatdown", 255, 60, 60, true, false)}, GOJO_FACE)
local rr=Gojo:FindFirstChild("ReversalRed",true);if rr then
local blast=rr:FindFirstChild("Blast") and rr.Blast:Clone()
local blastShort=rr:FindFirstChild("BlastShort") and rr.BlastShort:Clone()
if blast and blastShort then
PlaySound(hrp,"ReversalRedFire.mp3",{Volume=2,TimePosition=1})
blast.Parent=GetThrown();blastShort.Parent=GetThrown()
blast.CFrame=hrp.CFrame*CFrame.new(0,0,-3);blastShort.CFrame=hrp.CFrame*CFrame.new(0,4,-33)
EmitAll(blast,1);EmitAll(blastShort,1);game.Debris:AddItem(blast,3);game.Debris:AddItem(blastShort,3)
end
end
local animRT=LoadAnimation(animator,18459183268);animRT:Play();animRT.Priority=Enum.AnimationPriority.Action4

task.spawn(function()
task.wait(0.6)
local closestDist=math.huge;local closestHRP=nil;local closestHum=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
local tHum=p.Character:FindFirstChildOfClass("Humanoid")
if tHRP and tHum then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=tHum end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP;closestHum=obj end end
end
end
end
if not closestHRP or not closestHum then return end

local waited=0
repeat task.wait(0.1);waited=waited+0.1 until closestHum.FloorMaterial==Enum.Material.Air or waited>=2
if closestHum.FloorMaterial~=Enum.Material.Air then return end

hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3)
animRT:Stop(0.2)
KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)

local rightArmFB=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmFB;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesFB={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmFB
clone.CFrame=rightArmFB.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmFB;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesFB,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesFB) do if c and c.Parent then c:Destroy() end end end)
end)

local placaFB=Instance.new("Part")
placaFB.Size=Vector3.new(10,10,0.1);placaFB.CanCollide=false;placaFB.Anchored=true;placaFB.Transparency=1
placaFB.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaFB.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaFB);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaFB,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaFB,2)

local fbAnim=LoadAnimation(animator,16310343179)
fbAnim.Priority=Enum.AnimationPriority.Action4;fbAnim:Play()
fbAnim:AdjustSpeed(0);task.wait(0.05)
local jumpTo=math.max(0,fbAnim.Length-1);fbAnim.TimePosition=jumpTo
fbAnim:AdjustSpeed(1)
end)

elseif id:match("12510170988") and currentMoveset == 3 then
StopAllAnims();track:AdjustWeight(-9999999,0)
KJDialogue({mkKJText("Skull Cracker", 80, 140, 255, true, false)}, GOJO_FACE)
local anim=LoadAnimation(animator,18179181663);anim:Play();anim.Priority=Enum.AnimationPriority.Action4
end
if id:match("10466974800") then
StopAllAnims();track:AdjustWeight(-9999999,0)

local wallAnim=LoadAnimation(animator,12534735382)
wallAnim.Priority=Enum.AnimationPriority.Action4;wallAnim:Play()

local limitlessAnim=LoadAnimation(animator,13560306510)
limitlessAnim.Priority=Enum.AnimationPriority.Action4;limitlessAnim:Play();limitlessAnim:AdjustSpeed(2.7)
task.delay(1,function() limitlessAnim:Stop(0.2) end)

task.spawn(function()
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if not closestHRP then return end
local ok,vfx=pcall(function() return game:GetObjects("rbxassetid://102185762902096")[1] end)
if not ok or not vfx then return end
vfx.Parent=workspace
if vfx:IsA("Model") then
if not vfx.PrimaryPart then vfx.PrimaryPart=vfx:FindFirstChildWhichIsA("BasePart",true) end
vfx:PivotTo(closestHRP.CFrame)
else vfx.CFrame=closestHRP.CFrame end
for _,v in pairs(vfx:GetDescendants()) do
if v:IsA("ParticleEmitter") then v:Emit(20);v.Enabled=true
task.delay(0.3,function() if v then v.Enabled=false end end)
end
end
game.Debris:AddItem(vfx,4)
end)
end
if id:match("10471336737") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local variant=math.random(1,3)
if variant==1 then local a=LoadAnimation(animator,18440389930);a:Play(0.2);a.TimePosition=1.2;task.delay(0.6,function() a:Stop(0.4) end)
elseif variant==2 then local a=LoadAnimation(animator,18181348446);a:Play()
elseif variant==3 then

KJDialogue({mkKJText("Face Breaker", 80, 140, 255, true, false)}, GOJO_FACE)
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local d=(tHRP.Position-hrp.Position).Magnitude;if d<closestDist then closestDist=d;closestHRP=tHRP end end
end
end
end
if closestHRP then hrp.CFrame=closestHRP.CFrame*CFrame.new(0,0,3) end

local tpVFX=game.ReplicatedStorage:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources:FindFirstChild("KJEffects",true) and game.ReplicatedStorage.Resources.KJEffects:FindFirstChild("tpthing")
if tpVFX then
local v=GetAsset(tpVFX,{Parent=character:FindFirstChild("Torso") or hrp});pcall(function() v.Enabled=true;v:Emit(20) end);game.Debris:AddItem(v,2)
end

local rightArmV3=character:FindFirstChild("Right Arm")
pcall(function()
local att=game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.LastImpactFx.Attachment:Clone()
att.Position=Vector3.new(0,0,-4.45);att.Parent=hrp
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local att=game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.ArmBurst.Attachment:Clone()
att.Parent=rightArmV3;att.Position=Vector3.new(0,-1.13,0)
for _,c in ipairs(att:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(15);c.Enabled=false end end
game.Debris:AddItem(att,3)
end)
pcall(function()
local L=game.ReplicatedStorage.Emotes.redEnergy;local clonesV3={}
for i=1,2 do
local clone=L:Clone();clone.Parent=rightArmV3
clone.CFrame=rightArmV3.CFrame*CFrame.new(0,-0.8,0);clone.Anchored=false
local weld=Instance.new("WeldConstraint");weld.Parent=clone;weld.Part0=rightArmV3;weld.Part1=clone
for _,c in ipairs(clone:GetChildren()) do if c:IsA("ParticleEmitter") then c:Emit(1);c.Enabled=true end end
table.insert(clonesV3,clone)
end
task.delay(1.5,function() for _,c in ipairs(clonesV3) do if c and c.Parent then c:Destroy() end end end)
end)

local placaV3=Instance.new("Part")
placaV3.Size=Vector3.new(10,10,0.1);placaV3.CanCollide=false;placaV3.Anchored=true;placaV3.Transparency=1
placaV3.CFrame=hrp.CFrame*CFrame.new(8,-1,0);placaV3.Parent=workspace
for _,face in pairs({Enum.NormalId.Front,Enum.NormalId.Back}) do
local decal=Instance.new("Decal",placaV3);decal.Texture="rbxassetid://17702987052";decal.Face=face
end
TweenService:Create(placaV3,TweenInfo.new(1.5,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{CFrame=hrp.CFrame*CFrame.new(8,5,0)}):Play()
game.Debris:AddItem(placaV3,2)

local fbAnimV3=LoadAnimation(animator,16310343179)
fbAnimV3.Priority=Enum.AnimationPriority.Action4;fbAnimV3:Play()
fbAnimV3:AdjustSpeed(0);task.wait(0.05)
fbAnimV3.TimePosition=math.max(0,fbAnimV3.Length-1);fbAnimV3:AdjustSpeed(1)
end
end
if id:match("12510170988") and currentMoveset == 1 then
StopAllAnims();track:AdjustWeight(-9999999,0)
local slamAnim=LoadAnimation(animator,18897119503);slamAnim:Play();task.wait();slamAnim.TimePosition=1.5
local slamFX=Gojo:FindFirstChild("ShatteringSlam",true)
if slamFX and slamFX:FindFirstChild("Slam") then
local slamClone=slamFX.Slam:Clone()
task.delay(0.65,function()
slamClone.Parent=GetThrown();slamClone.CFrame=hrp.CFrame*CFrame.new(0,-2.5,0)
for _,desc in pairs(slamClone:GetDescendants()) do
if desc:IsA("ParticleEmitter") and not desc.Name:match("Crack1") then
if desc.FlipbookMode~=Enum.ParticleFlipbookMode.OneShot then desc:Emit(1) end
end
end
game.Debris:AddItem(slamClone,3)
end)
end
task.spawn(function()

task.wait(math.max(0, (slamAnim.Length or 3) - 2))

if math.random(1,2) == 1 then
KJDialogue({mkKJText("BLACK FLASH!!", 0, 80, 255, true, true)}, GOJO_FACE)

local bfAnim=LoadAnimation(animator,104956990421479);bfAnim:Play();bfAnim.Priority=Enum.AnimationPriority.Action4
task.delay(2,function() bfAnim:Stop(0.4) end)

local bfEffect=Gojo:FindFirstChild("BlackFlashWhiff",true)
if bfEffect then
local clone=bfEffect:Clone();clone.Parent=GetThrown();clone.CFrame=hrp.CFrame*CFrame.new(0,0,-2)
for _,v in pairs(clone:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(35) end end
local sndBF=Instance.new("Sound",hrp);sndBF.SoundId="rbxassetid://7867646102";sndBF.Volume=5;sndBF:Play()
game.Debris:AddItem(clone,2);game.Debris:AddItem(sndBF,3)
end
end
end)
end
end)
connections[character.Name]=animConn
Notification("The Strongest Of Today | Made by: 223_luiz124_23013 on discord",10)

humanoid.Died:Connect(function()
task.wait(0.1)
local legs={"Left Leg","Right Leg","Left Foot","Right Foot","LeftLowerLeg","RightLowerLeg","LeftUpperLeg","RightUpperLeg","LeftFoot","RightFoot"}
for _,name in ipairs(legs) do
local part=character:FindFirstChild(name)
if part then
part.Transparency=1;part.CanCollide=false

for _,child in ipairs(part:GetChildren()) do
if child:IsA("BasePart") or child:IsA("MeshPart") then
child.Transparency=1;child.CanCollide=false
end
end
end
end

for _,acc in ipairs(character:GetChildren()) do
if acc:IsA("Accessory") then
local handle=acc:FindFirstChild("Handle")
if handle then
local weld=handle:FindFirstChildOfClass("Weld")
if weld and weld.Part1 then
local partName=weld.Part1.Name
if partName:lower():find("leg") or partName:lower():find("foot") then
handle.Transparency=1
end
end
end
end
end
end)

local movesetSlotNames = {
[1]={[1]="Reversal Red:Aka",[2]="Basic Barrier",[3]="Strike",[4]="Infinity"},
[2]={[1]="Black Flash",[2]="Basic Barrier",[3]="Face Breaker",[4]="Reversal Beatdown"},
[3]={[1]="Cursed Technique:Red",[2]="Basic Barrier",[3]="Knee Breaker",[4]="Skull Cracker"},
}
local baseSlotOriginals={"Normal Punch","Consecutive Punches","Shove","Uppercut"}

local t2g={["2"]={o="Table Flip",n="Hollow Technique: Purple"},["3"]={o="Serious Punch",n="200% Purple"}}
coroutine.wrap(function()
local pg=game.Players.LocalPlayer.PlayerGui
while humanoid.Health>0 do
local hb=pg:FindFirstChild("Hotbar") or pg:FindFirstChild("HotbarGui")
if hb then local bp=hb:FindFirstChild("Backpack") if bp then local hf=bp:FindFirstChild("Hotbar") if hf then

local msNames=movesetSlotNames[currentMoveset] or movesetSlotNames[1]
local isAir=humanoid.FloorMaterial==Enum.Material.Air
local variantSlots={[1]=true}
for bn=1,4 do
local b=hf:FindFirstChild(tostring(bn));b=b and b:FindFirstChild("Base")
if b then local tn=b:FindFirstChild("ToolName") if tn then
local isOriginal=tn.Text==baseSlotOriginals[bn]
local isOtherMS=false
for ms=1,3 do if ms~=currentMoveset and movesetSlotNames[ms][bn]==tn.Text then isOtherMS=true end end
if isOriginal or isOtherMS then tn.Text=msNames[bn];tn.Font=Enum.Font.Sarpanch end
end
local vl=b:FindFirstChild("VariantLabel")
if variantSlots[bn] and isAir then
if not vl then
vl=Instance.new("TextLabel",b);vl.Name="VariantLabel"
vl.Size=UDim2.new(1,0,0,14);vl.Position=UDim2.new(0,0,1,2)
vl.BackgroundTransparency=1;vl.Font=Enum.Font.Sarpanch
vl.TextColor3=Color3.fromRGB(0,170,255);vl.TextScaled=true;vl.ZIndex=10
end
vl.Text="VARIANT"
else
if vl then vl.Text="" end
end
end
end

for bn,td in pairs(t2g) do
local b=hf:FindFirstChild(bn);b=b and b:FindFirstChild("Base")
if b then local tn=b:FindFirstChild("ToolName") if tn and tn.Text==td.o then tn.Text=td.n;tn.Font=Enum.Font.Sarpanch end end
end

for _,child in ipairs(bp:GetChildren()) do
if child.Name~="Hotbar" and child:IsA("Frame") then

for _,sn in ipairs({"1","4"}) do
local slot=child:FindFirstChild(sn)
if slot then slot.Visible=false end
end
end
end
end end end
wait(0.1)
end
end)()
local lapseTool=Instance.new("Tool");lapseTool.Name="Lapse: Blue";lapseTool.RequiresHandle=false;lapseTool.Parent=LocalPlayer.Backpack
local lapseCooldown=false;local LAPSE_CD=12
local function LapseBlueActivate()
if lapseCooldown then return end
local sndLapse=Instance.new("Sound",hrp);sndLapse.SoundId="rbxassetid://120124330408448";sndLapse.Volume=3;sndLapse:Play();game.Debris:AddItem(sndLapse,5)
lapseCooldown=true

task.spawn(function()
local hand=character:FindFirstChild("Right Arm") or character:FindFirstChild("RightHand")
if hand then
local ok,blueVFX=pcall(function() return game:GetObjects("rbxassetid://13459836179")[1] end)
if ok and blueVFX then
blueVFX.Parent=character
if blueVFX:IsA("Model") and not blueVFX.PrimaryPart then
for _,p in pairs(blueVFX:GetDescendants()) do
if p:IsA("BasePart") then blueVFX.PrimaryPart=p;break end
end
end
for _,part in pairs(blueVFX:GetDescendants()) do
if part:IsA("BasePart") then
part.CanCollide=false;part.Massless=true;part.Anchored=false
part.CFrame=hand.CFrame
local weld=Instance.new("WeldConstraint");weld.Part0=hand;weld.Part1=part;weld.Parent=part
end
end
blueVFX:PivotTo(hand.CFrame)
game.Debris:AddItem(blueVFX,2)
end
end
end)
local anim=Instance.new("Animation");anim.AnimationId="rbxassetid://17292579443"
local track=humanoid:LoadAnimation(anim);track.Priority=Enum.AnimationPriority.Action4;track:Play()
task.delay(0.3,function()
local closestDist=math.huge;local closestHRP=nil
for _,p in ipairs(Players:GetPlayers()) do
if p~=LocalPlayer and p.Character then
local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
if tHRP then local dist=(tHRP.Position-hrp.Position).Magnitude;if dist<closestDist then closestDist=dist;closestHRP=tHRP end end
end
end
for _,obj in ipairs(workspace:GetDescendants()) do
if obj:IsA("Humanoid") and obj.Health>0 then
local model=obj.Parent
if model and model~=character then
local tHRP=model:FindFirstChild("HumanoidRootPart")
if tHRP then local dist=(tHRP.Position-hrp.Position).Magnitude;if dist<closestDist then closestDist=dist;closestHRP=tHRP end end
end
end
end
if closestHRP then
local targetCF=closestHRP.CFrame*CFrame.new(0,0,-4)
local root=character:FindFirstChild("HumanoidRootPart")
if root then
root.CFrame=targetCF
local conn;local frames=0
conn=RunService.Heartbeat:Connect(function()
frames=frames+1;root.CFrame=targetCF;if frames>=3 then conn:Disconnect() end
end)
end
end
end)
task.spawn(function()
local pg=game.Players.LocalPlayer.PlayerGui;local slot=nil
for _,v in ipairs(pg:GetDescendants()) do if v:IsA("TextLabel") and v.Text=="Lapse: Blue" then slot=v.Parent and v.Parent.Parent;break end end
if slot then
local overlay=Instance.new("Frame");overlay.Size=UDim2.new(1,0,1,0);overlay.BackgroundColor3=Color3.fromRGB(0,0,0);overlay.BackgroundTransparency=0.4;overlay.ZIndex=10;overlay.Parent=slot
local cdLabel=Instance.new("TextLabel");cdLabel.Size=UDim2.new(1,0,1,0);cdLabel.BackgroundTransparency=1;cdLabel.TextColor3=Color3.fromRGB(255,255,255);cdLabel.Font=Enum.Font.GothamBold;cdLabel.TextScaled=true;cdLabel.ZIndex=11;cdLabel.Parent=overlay
for i=LAPSE_CD,1,-1 do cdLabel.Text=tostring(i);task.wait(1) end
overlay:Destroy()
end
lapseCooldown=false
end)
end
lapseTool.Activated:Connect(LapseBlueActivate)
UIS.InputBegan:Connect(function(input,gp)
if gp then return end
if input.KeyCode==Enum.KeyCode.Z then LapseBlueActivate() end
end)
task.spawn(function()
task.wait(2);local pg=game.Players.LocalPlayer.PlayerGui
for _,v in ipairs(pg:GetDescendants()) do
if v:IsA("TextLabel") and v.Text=="Lapse: Blue" then local slot=v.Parent and v.Parent.Parent;if slot then slot.LayoutOrder=-2;break end end
end
end)

currentMoveset = currentMoveset or 1
local movesetNames = {"Moveset 1", "Moveset 2", "Moveset 3"}

local function SetMoveset(n)
currentMoveset = n
KJDialogue({mkKJText(movesetNames[n], 80, 140, 255, true, false)}, GOJO_FACE)

task.spawn(function()
local pg = LocalPlayer.PlayerGui
for _,v in ipairs(pg:GetDescendants()) do
if v:IsA("TextLabel") and (v.Text=="Reverse Cursed Technique" or v.Text:find("Moveset")) then
v.Text = "RCT | MS"..n
end
end
end)
end

do
local pg = LocalPlayer:WaitForChild("PlayerGui")
local sg2 = Instance.new("ScreenGui"); sg2.Name = "MovesetBtn"; sg2.ResetOnSpawn = false; sg2.IgnoreGuiInset = true; sg2.Parent = pg

local wmSg=Instance.new("ScreenGui");wmSg.Name="WatermarkGui";wmSg.ResetOnSpawn=false;wmSg.IgnoreGuiInset=true;wmSg.Parent=pg
local wmLabel=Instance.new("TextLabel",wmSg)
wmLabel.Size=UDim2.new(0,300,0,20)
wmLabel.Position=UDim2.new(0.5,-150,0,8)
wmLabel.BackgroundTransparency=1
wmLabel.Text="Script Made by 223_luiz | discord.gg/9b9KWCphE"
wmLabel.TextColor3=Color3.fromRGB(0,170,255)
wmLabel.Font=Enum.Font.GothamBold
wmLabel.TextSize=13
wmLabel.TextStrokeTransparency=0.5
wmLabel.TextStrokeColor3=Color3.fromRGB(0,0,0)
local msBtn = Instance.new("TextButton", sg2)
msBtn.Size = UDim2.new(0, 180, 0, 36)
msBtn.Position = UDim2.new(0.5, -90, 0, 48)
msBtn.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
msBtn.BorderSizePixel = 0
msBtn.Text = "⚔ MOVESET: 1"
msBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
msBtn.Font = Enum.Font.GothamBold
msBtn.TextSize = 13
msBtn.AutoButtonColor = false
local msCorner = Instance.new("UICorner", msBtn); msCorner.CornerRadius = UDim.new(0, 8)
local msStroke = Instance.new("UIStroke", msBtn); msStroke.Color = Color3.fromRGB(200, 50, 50); msStroke.Thickness = 1.5
local msColors = {
[1]={bg=Color3.fromRGB(30,10,10),text=Color3.fromRGB(255,80,80),stroke=Color3.fromRGB(200,50,50)},
[2]={bg=Color3.fromRGB(10,30,10),text=Color3.fromRGB(80,255,80),stroke=Color3.fromRGB(50,200,50)},
[3]={bg=Color3.fromRGB(10,10,30),text=Color3.fromRGB(80,80,255),stroke=Color3.fromRGB(50,50,200)},
}
msBtn.MouseButton1Click:Connect(function()
SetMoveset((currentMoveset % 3) + 1)
local c = msColors[currentMoveset]
msBtn.Text = "⚔ MOVESET: "..currentMoveset
msBtn.TextColor3 = c.text
msBtn.BackgroundColor3 = c.bg
msStroke.Color = c.stroke
end)
end

local rctTool=Instance.new("Tool");rctTool.Name="Reverse Cursed Technique";rctTool.RequiresHandle=false;rctTool.Parent=LocalPlayer.Backpack
local rctActive=false;local rctCooldown=false;local RCT_CD=5;local rctConn=nil;local rctSpeedConn=nil;local rctVFX=nil

local function RCTActivate()
if rctCooldown then return end
local sndRCT=Instance.new("Sound",hrp);sndRCT.SoundId="rbxassetid://120714138513879";sndRCT.Volume=3;sndRCT:Play();game.Debris:AddItem(sndRCT,5)
rctCooldown=true
if rctActive then
rctActive=false
if rctConn then rctConn:Disconnect();rctConn=nil end
if rctSpeedConn then rctSpeedConn:Disconnect();rctSpeedConn=nil end
humanoid.WalkSpeed=16
if rctVFX and rctVFX.Parent then rctVFX:Destroy();rctVFX=nil end

pcall(function() hrp:FindFirstChild("RCT_Light"):Destroy() end)
pcall(function() hrp:FindFirstChild("RCT_Att"):Destroy() end)
KJDialogue({mkKJText("RCT: OFF", 80, 140, 255, false, false)}, GOJO_FACE)
else
rctActive=true
KJDialogue({mkKJText("Reverse Cursed Technique!", 0, 200, 255, true, false)}, GOJO_FACE)
rctSpeedConn=RunService.Heartbeat:Connect(function()
pcall(function() humanoid.WalkSpeed=35 end)
end)
rctConn=RunService.Heartbeat:Connect(function()
pcall(function()
humanoid.PlatformStand=false
character:SetAttribute("Stunned",false)
character:SetAttribute("Ragdolled",false)
end)
end)
task.spawn(function()
local vfxFolder=Instance.new("Folder",workspace);vfxFolder.Name="RCT_VFX";rctVFX=vfxFolder
local att=Instance.new("Attachment",hrp);att.Name="RCT_Att";att.Parent=hrp
local p=Instance.new("ParticleEmitter",att)
p.Color=ColorSequence.new(Color3.fromRGB(0,200,255))
p.LightEmission=1;p.LightInfluence=0
p.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0.3),NumberSequenceKeypoint.new(1,0)})
p.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.2),NumberSequenceKeypoint.new(1,1)})
p.Speed=NumberRange.new(2,5);p.Rate=20;p.Lifetime=NumberRange.new(1,2)
p.SpreadAngle=Vector2.new(180,180);p.RotSpeed=NumberRange.new(-45,45)
p.Rotation=NumberRange.new(0,360);p.Parent=att
local light=Instance.new("PointLight",hrp);light.Color=Color3.fromRGB(0,200,255);light.Brightness=2;light.Range=12;light.Name="RCT_Light"
end)
end
task.spawn(function()
local pg=game.Players.LocalPlayer.PlayerGui;local slot=nil
for _,v in ipairs(pg:GetDescendants()) do if v:IsA("TextLabel") and v.Text=="Reverse Cursed Technique" then slot=v.Parent and v.Parent.Parent;break end end
if slot then
local overlay=Instance.new("Frame");overlay.Size=UDim2.new(1,0,1,0);overlay.BackgroundColor3=Color3.fromRGB(0,0,0);overlay.BackgroundTransparency=0.4;overlay.ZIndex=10;overlay.Parent=slot
local cdLabel=Instance.new("TextLabel");cdLabel.Size=UDim2.new(1,0,1,0);cdLabel.BackgroundTransparency=1;cdLabel.TextColor3=Color3.fromRGB(255,255,255);cdLabel.Font=Enum.Font.GothamBold;cdLabel.TextScaled=true;cdLabel.ZIndex=11;cdLabel.Parent=overlay
for i=RCT_CD,1,-1 do cdLabel.Text=tostring(i);task.wait(1) end
overlay:Destroy()
end
rctCooldown=false
end)
end
rctTool.Activated:Connect(RCTActivate)
UIS.InputBegan:Connect(function(input,gp)
if gp then return end
if input.KeyCode==Enum.KeyCode.X then RCTActivate() end
end)
task.spawn(function()
task.wait(2);local pg=game.Players.LocalPlayer.PlayerGui
for _,v in ipairs(pg:GetDescendants()) do
if v:IsA("TextLabel") and v.Text=="Reverse Cursed Technique" then local slot=v.Parent and v.Parent.Parent;if slot then slot.LayoutOrder=-1;break end end
end
end)
local BLOCK_ANIM_ID="rbxassetid://10470389827";local BLOCK_VFX_ANIM="rbxassetid://18459183268"
local blockParts={};local blockAnimTrack=nil
local function StopBlock()
if blockAnimTrack then blockAnimTrack:Stop(0.3);blockAnimTrack=nil end
for _,d in ipairs(blockParts) do if d.part then d.part:Destroy() end end;blockParts={}
end
local function SpawnBlockParts()
for i=1,16 do
local p=Instance.new("Part");p.Anchored=true;p.CanCollide=false
local s=math.random(5,10)/10;p.Size=Vector3.new(s,s,s);p.Material=Enum.Material.Slate;p.Color=Color3.fromRGB(70,70,70);p.Parent=workspace
table.insert(blockParts,{part=p,angle=(math.pi*2/16)*i,currentDist=0,targetDist=math.random(3,6),height=math.random(-1,5),rot=Vector3.new(math.random(-2,2),math.random(-2,2),math.random(-2,2))})
end
end
RunService.RenderStepped:Connect(function(dt)
local blockActive=nil
for _,track in ipairs(animator:GetPlayingAnimationTracks()) do if track.Animation.AnimationId==BLOCK_ANIM_ID then blockActive=track;break end end
if blockActive and currentMoveset == 1 then
if not blockAnimTrack or not blockAnimTrack.IsPlaying then
local newAnim=Instance.new("Animation");newAnim.AnimationId=BLOCK_VFX_ANIM
blockAnimTrack=animator:LoadAnimation(newAnim);blockAnimTrack.Priority=Enum.AnimationPriority.Action;blockAnimTrack:Play()
SpawnBlockParts()
end
blockActive:AdjustWeight(0.001);local t=tick()
for _,d in ipairs(blockParts) do
if d.part then
d.currentDist=d.currentDist+(d.targetDist-d.currentDist)*dt*3.5
local x=math.cos(d.angle+t)*d.currentDist;local z=math.sin(d.angle+t)*d.currentDist
d.part.CFrame=hrp.CFrame*CFrame.new(x,d.height+math.sin(t+d.angle)*0.5,z)*CFrame.Angles(t*d.rot.X,t*d.rot.Y,t*d.rot.Z)
end
end
else if #blockParts>0 or blockAnimTrack then StopBlock() end end
end)

local M1_ANIM_MAP = {
	["rbxassetid://10469493270"] = {CustomAnim="rbxassetid://17888704024", BodyPart="Right Arm", SoundFile="M1Hit1.mp3"},
	["rbxassetid://10469630950"] = {CustomAnim="rbxassetid://13532600125", BodyPart="Left Arm",  SoundFile="M1Hit2.mp3"},
	["rbxassetid://10469639222"] = {CustomAnim="rbxassetid://13295919399", BodyPart="Left Arm",  SoundFile="M1Hit3.mp3"},
	["rbxassetid://10469643643"] = {CustomAnim="rbxassetid://13294471966", BodyPart="Left Leg",  SoundFile="M1Hit4.mp3", Heavy=true},
}
local function stopAllCustomAnims()
	for _,data in pairs(M1_ANIM_MAP) do
		local playing=IsAnimPlaying(animator,data.CustomAnim:match("%d+"))
		if playing then playing:Stop() end
	end
end

local M1HitCount = 0
local lastHitTime = 0
local COMBO_TIMEOUT = 1.5

local function playBlackFlash(eHRP)
	if not Gojo then return end
	local blackFlashFolder = Gojo:FindFirstChild("BlackFlash", true) or
	                         Gojo:FindFirstChild("Black Flash", true)
	if not blackFlashFolder then

		local bfEffect = Gojo:FindFirstChild("BlackFlashWhiff", true)
		if bfEffect then
			local clone = GetAsset(bfEffect, {Parent=GetThrown(), CFrame=eHRP.CFrame})
			spawn(function()
				local s = Instance.new("Sound", eHRP)
				s.PlayOnRemove = true; s.Volume = 5
				pcall(function() s.SoundId = getcustomasset("TSEKSounds/BlackFlash.mp3") end)
				s:Destroy()
			end)
			EmitAll(clone, 3)
			game.Debris:AddItem(clone, 3)
		end
		return
	end
	for _, effect in ipairs(blackFlashFolder:GetChildren()) do
		local clone = effect:Clone()
		clone.Parent = GetThrown()
		clone.CFrame = eHRP.CFrame * CFrame.new(0, 1.5, 0)
		EmitAll(clone, 8)
		game.Debris:AddItem(clone, 3.5)
	end
	spawn(function()
		local s = Instance.new("Sound", eHRP)
		s.PlayOnRemove = true; s.Volume = 5
		pcall(function() s.SoundId = getcustomasset("TSEKSounds/BlackFlash.mp3") end)
		s:Destroy()
	end)
	print("⚡ BLACK FLASH VFX ATIVADO!")
end

character:GetAttributeChangedSignal("LastM1Hitted"):Connect(function()
	if not Gojo then return end
	local attributeValue = character:GetAttribute("LastM1Hitted")
	if not attributeValue then return end
	local hitName = attributeValue:match("^(.-);;")
	if not hitName then return end
	local enemy = workspace.Live:FindFirstChild(hitName)
	if not enemy then return end
	local eHRP = enemy:FindFirstChild("HumanoidRootPart")
	if not eHRP then return end

	local currentTime = tick()
	if currentTime - lastHitTime > COMBO_TIMEOUT then
		M1HitCount = 0
	end
	M1HitCount += 1
	lastHitTime = currentTime
	print(`M1 Hit #{M1HitCount}`)

	local hitFolder = Gojo:FindFirstChild("Hit", true)
	if hitFolder then
		local lightHit = hitFolder:FindFirstChild("Light", true)
		if lightHit then
			local clone = lightHit:Clone()
			clone.Parent = GetThrown(); clone.Anchored = false
			clone.CFrame = eHRP.CFrame * CFrame.new(0, 1.5, 0)
			EmitAll(clone, 8)
			game.Debris:AddItem(clone, 2)
		end

		if math.random(1, 4) == 1 then
			local heavyHit = hitFolder:FindFirstChild("Heavy", true)
			if heavyHit then
				local clone = heavyHit:Clone()
				clone.Parent = GetThrown(); clone.Anchored = false
				clone.CFrame = eHRP.CFrame * CFrame.new(0, 1.8, 0)
				EmitAll(clone, 8)
				game.Debris:AddItem(clone, 2.5)
			end
		end
	end

	if M1HitCount >= 4 then
		task.delay(0.1, function()
			playBlackFlash(eHRP)
		end)
		M1HitCount = 0
	end
end)
animator.AnimationPlayed:Connect(function(track)
	local id=track.Animation.AnimationId
	local data=M1_ANIM_MAP[id]
	if not data then return end
	stopAllCustomAnims()
	track:AdjustWeight(-9999999,0)
	local a=Instance.new("Animation");a.AnimationId=data.CustomAnim
	local t=animator:LoadAnimation(a)

	t:Play()

	track.Stopped:Connect(function()
		pcall(function() t:Stop(0.1) end)
	end)
	local ce=Gojo:FindFirstChild("CursedEnergy",true)
	if ce and ce:FindFirstChild("Arm") then
		local limb=character:FindFirstChild(data.BodyPart)
		if limb then
			local armEffect=ce.Arm:Clone()
			armEffect.Parent=limb
			local w=Instance.new("Weld",armEffect);w.Part0=armEffect;w.Part1=limb
			for _,v in pairs(armEffect:GetDescendants()) do if v:IsA("ParticleEmitter") then v:Emit(v:GetAttribute("EmitCount") or 5) end end
			game.Debris:AddItem(armEffect,0.7)
		end
	end
end)

local spacerTool=Instance.new("Tool");spacerTool.Name="Spacer";spacerTool.RequiresHandle=false;spacerTool.ToolTip="";spacerTool.TextureId="rbxassetid://0";spacerTool.Parent=LocalPlayer.Backpack
task.spawn(function()
task.wait(2);local pg=game.Players.LocalPlayer.PlayerGui
for _,v in ipairs(pg:GetDescendants()) do
if v:IsA("TextLabel") and v.Text=="Spacer" then
local slot=v.Parent and v.Parent.Parent
if slot then
local spacerLeft=slot:Clone();spacerLeft.Name="SpacerLeft";spacerLeft.LayoutOrder=0;spacerLeft.Parent=slot.Parent;spacerLeft.BackgroundTransparency=1
for _,d in ipairs(spacerLeft:GetDescendants()) do
if d:IsA("TextLabel") or d:IsA("TextButton") then d.TextTransparency=1;d.BackgroundTransparency=1
elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then d.ImageTransparency=1;d.BackgroundTransparency=1
elseif d:IsA("Frame") then d.BackgroundTransparency=1 end
end;break
end
end
end
end)
task.spawn(function()
task.wait(2);local pg=game.Players.LocalPlayer.PlayerGui
for _,v in ipairs(pg:GetDescendants()) do
if v:IsA("TextLabel") and v.Text=="Spacer" then
local slot=v.Parent and v.Parent.Parent
if slot then slot.BackgroundTransparency=1
for _,d in ipairs(slot:GetDescendants()) do
if d:IsA("TextLabel") or d:IsA("TextButton") then d.TextTransparency=1;d.BackgroundTransparency=1
elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then d.ImageTransparency=1;d.BackgroundTransparency=1
elseif d:IsA("Frame") then d.BackgroundTransparency=1 end
end;break
end
end
end
end)
;(getgenv and getgenv() or _G).Death_Port_SkillMaker_Create("Limitless Speed","GO!",8,false,function()
KJDialogue({mkKJText("Limitless Speed!", 80, 140, 255, true, false)}, GOJO_FACE)

local sndDomain=Instance.new("Sound",game.CoreGui)
sndDomain.SoundId="rbxassetid://135638130434387";sndDomain.Volume=3;sndDomain.PlaybackSpeed=1;sndDomain:Play()
local lsGui=Instance.new("ScreenGui",LocalPlayer.PlayerGui)
lsGui.Name="LSCinematicGui";lsGui.IgnoreGuiInset=true
local lsTop=Instance.new("Frame",lsGui)
lsTop.Size=UDim2.new(1,0,0.18,0);lsTop.Position=UDim2.new(0,0,-0.2,0)
lsTop.BackgroundColor3=Color3.new(0,0,0);lsTop.BorderSizePixel=0;lsTop.ZIndex=10
local lsBot=lsTop:Clone();lsBot.Parent=lsGui;lsBot.Position=UDim2.new(0,0,1,0)
TweenService:Create(lsTop,TweenInfo.new(0.5,Enum.EasingStyle.Quart),{Position=UDim2.new(0,0,0,0)}):Play()
TweenService:Create(lsBot,TweenInfo.new(0.5,Enum.EasingStyle.Quart),{Position=UDim2.new(0,0,0.82,0)}):Play()
task.spawn(function()
local cam=workspace.CurrentCamera
cam.CameraType=Enum.CameraType.Scriptable
cam.FieldOfView=35
cam.CFrame=hrp.CFrame*CFrame.new(0,1.2,-4.5)*CFrame.Angles(0,math.pi,0)
task.wait(1.1)
TweenService:Create(cam,TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{
CFrame=hrp.CFrame*CFrame.new(0,10,-28)*CFrame.Angles(math.rad(-15),math.pi,0),FieldOfView=100
}):Play()
end)

local domAnim2=Instance.new("Animation");domAnim2.AnimationId="rbxassetid://15020965094"
local domTrack2=humanoid:LoadAnimation(domAnim2)
hrp.Anchored=true;domTrack2:Play();domTrack2:AdjustSpeed(0.6)
task.wait(1.1)
local okD,objD=pcall(function() return game:GetObjects("rbxassetid://14724387063")[1] end)
if okD and objD then
local folder=Instance.new("Folder",workspace);folder.Name="DomainExpansion"
for _,part in ipairs(objD:GetDescendants()) do
if part:IsA("BasePart") then
part.Anchored=true;part.CanCollide=false;part.CFrame=hrp.CFrame;part.Parent=folder
end
end
objD:Destroy();task.wait(3);folder:Destroy()
end

TweenService:Create(lsTop,TweenInfo.new(0.5),{Position=UDim2.new(0,0,-0.2,0)}):Play()
TweenService:Create(lsBot,TweenInfo.new(0.5),{Position=UDim2.new(0,0,1,0)}):Play()
local cam2=workspace.CurrentCamera
TweenService:Create(cam2,TweenInfo.new(0.5),{FieldOfView=70}):Play()
task.wait(0.5)
cam2.CameraType=Enum.CameraType.Custom
lsGui:Destroy();hrp.Anchored=false;domTrack2:Stop(0.3)
repeat task.wait(0.1) until not sndDomain.IsPlaying or not sndDomain.Parent
game.Debris:AddItem(sndDomain,1)

task.spawn(function()
local head=character:WaitForChild("Head",6)
if not head then return end
for _,v in ipairs(head:GetChildren()) do if v:IsA("Decal") then v:Destroy() end end
local okE,eyesModel=pcall(function() return game:GetObjects("rbxassetid://138546464445156")[1] end)
if okE and eyesModel then
for _,part in ipairs(eyesModel:GetDescendants()) do
if part:IsA("BasePart") or part:IsA("MeshPart") then
local clone=part:Clone();clone.Parent=head
clone.Anchored=false;clone.CanCollide=false;clone.Transparency=0
clone.CFrame=head.CFrame*CFrame.new(0,0.1,-0.52)
local weld=Instance.new("WeldConstraint");weld.Part0=head;weld.Part1=clone;weld.Parent=clone
end
end
eyesModel:Destroy()
end
end)

local warmup=LoadAnimation(animator,14611879113);warmup.Priority=Enum.AnimationPriority.Action4;warmup:Play();warmup.TimePosition=5
task.wait(2.2);warmup:Stop()
local runStart=LoadAnimation(animator,112620365240235);runStart.Priority=Enum.AnimationPriority.Action4;runStart:Play();runStart:AdjustSpeed(1)
local isRunning=true
local bvLS=Instance.new("BodyVelocity");bvLS.MaxForce=Vector3.new(100000,0,100000);bvLS.Velocity=Vector3.new(0,0,0);bvLS.Parent=hrp
local runConn=RunService.Heartbeat:Connect(function()
if isRunning and bvLS and hrp then
local dir=hrp.CFrame.LookVector
bvLS.Velocity=Vector3.new(dir.X*125,bvLS.Velocity.Y,dir.Z*125)
end
end)
task.wait(1.5);runStart:Stop()
local runMove=LoadAnimation(animator,18897115785);runMove.Priority=Enum.AnimationPriority.Action4;runMove.Looped=true;runMove:Play();runMove:AdjustSpeed(1)
task.wait(8.5);runMove:Stop()
isRunning=false;runConn:Disconnect();if bvLS then bvLS:Destroy() end
local runEnd=LoadAnimation(animator,102814369422840);runEnd.Priority=Enum.AnimationPriority.Action4;runEnd:Play();runEnd:AdjustSpeed(1)
task.wait(1.8);runEnd:Stop()
end)
task.spawn(function()
task.wait(3);local pg=game.Players.LocalPlayer.PlayerGui
for _,v in ipairs(pg:GetDescendants()) do
if v:IsA("TextLabel") and v.Text=="Limitless Speed" then
local slot=v.Parent and v.Parent.Parent
if slot then
for _,d in ipairs(slot:GetDescendants()) do
if d:IsA("ParticleEmitter") then d.Color=ColorSequence.new(Color3.fromRGB(0,120,255));pcall(function() d.LightColor=Color3.fromRGB(0,120,255) end) end
if d:IsA("PointLight") or d:IsA("SurfaceLight") or d:IsA("SpotLight") then d.Color=Color3.fromRGB(0,120,255) end
end
end;break
end
end
end)
;(getgenv and getgenv() or _G).Death_Port_SkillMaker_Create("Neutral Limitless","REVERSE FLOAT",15,false,function()
if not hrp or not humanoid then return end
local animPose=Instance.new("Animation");animPose.AnimationId="rbxassetid://15503060232"
local track=humanoid:LoadAnimation(animPose);track.Priority=Enum.AnimationPriority.Action4;track:Play()
task.wait(0.1);track.TimePosition=3;track:AdjustSpeed(0)
local startY=hrp.Position.Y
local bv=Instance.new("BodyVelocity");bv.MaxForce=Vector3.new(0,math.huge,0);bv.Velocity=Vector3.new(0,25,0);bv.Parent=hrp
while hrp.Position.Y<startY+60 do task.wait() end
bv.Velocity=Vector3.new(0,0.1,0)
local inicio=tick();while tick()-inicio<12 do track.TimePosition=3;track:AdjustSpeed(0);task.wait() end
track.TimePosition=3;track:AdjustSpeed(-1);bv.Velocity=Vector3.new(0,-25,0)
pcall(function()
local shockAtt=game.ReplicatedStorage.Emotes.VFX.RealAssets["Heart Strike"].Shock.Attachment:Clone()
shockAtt.Parent=hrp
for _,p in pairs(shockAtt:GetDescendants()) do if p:IsA("ParticleEmitter") then p.Enabled=true end end
game.Debris:AddItem(shockAtt,3)
end)
while hrp.Position.Y>startY+2 do task.wait() end
track:Stop();bv:Destroy()
end)
end
local function Run()
local char=LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
pcall(DoTheGojo,char)
end
spawn(Run)
LocalPlayer.CharacterAdded:Connect(function(char) task.wait(1);pcall(DoTheGojo,char) end)
coroutine.wrap(function()
local pg=game.Players.LocalPlayer.PlayerGui
local barDone=false
while not barDone do
for _,o in ipairs(pg:GetDescendants()) do
if o:IsA("ImageLabel") then
if o.Name:lower()=="bar" and o.Parent and o.Parent.Name:lower()=="bar" then
o.Image="rbxassetid://17136251960";o.ImageColor3=Color3.fromRGB(15,30,80);barDone=true
elseif o.Name:lower()=="glow" then
o.Image="rbxassetid://17136251821";o.ImageColor3=Color3.fromRGB(0,80,180)
end
end
end
task.wait(0.5)
end
end)()

coroutine.wrap(function()
local pg=game.Players.LocalPlayer.PlayerGui
while true do
for _,o in ipairs(pg:GetDescendants()) do
if o:IsA("TextLabel") or o:IsA("TextButton") then
local t=o.Text:upper()
if t=="SERIOUS MODE" or t=="HOLLOW PURPLE" or t=="THE STRONGEST OF TODAY" or t:find("ULTIMATE") then
o.Text="SIX EYES"
o.TextColor3=Color3.fromRGB(80,140,255)
o.TextStrokeTransparency=0.5
o.TextStrokeColor3=Color3.fromRGB(0,40,120)
end
end
end
task.wait(0.3)
end
end)()

local SKIN_SHIRT = 15678521495
local SKIN_PANTS = 136784072871353
local SKIN_ACCS = {125907701689556,116126869159050,91809477615050,71160817920928}

local function weldAccessory(acc, char)
	if not acc or not acc:IsA("Accessory") or not acc:FindFirstChild("Handle") then return end
	for _, c in ipairs(char:GetDescendants()) do
		for _, f in ipairs(acc.Handle:GetChildren()) do
			if f:IsA("Attachment") and c:FindFirstChild(f.Name) and c[f.Name]:IsA("Attachment") then
				local w = Instance.new("Weld")
				w.Name = "AccessoryWeld"; w.Part0 = acc.Handle; w.Part1 = c
				w.C0 = f.CFrame; w.C1 = c[f.Name].CFrame; w.Parent = acc.Handle
				return
			end
		end
	end
end
local function loadAccessory(id, char)
	if id == 0 then return end
	local ok, obj = pcall(function() return game:GetObjects("rbxassetid://" .. id)[1] end)
	if not ok or not obj then return end
	if obj:IsA("Model") then
		for _, v in ipairs(obj:GetDescendants()) do
			if v:IsA("Accessory") then v.Parent = char; weldAccessory(v, char) end
		end
		obj:Destroy()
	elseif obj:IsA("Accessory") then
		obj.Parent = char; weldAccessory(obj, char)
	end
end
local function forceAnyShirt(char)
	local ok, obj = pcall(function() return game:GetObjects("rbxassetid://" .. SKIN_SHIRT)[1] end)
	if not ok or not obj then return end
	local classicShirt
	if obj:IsA("Shirt") then classicShirt = obj
	elseif obj:IsA("Model") then classicShirt = obj:FindFirstChildWhichIsA("Shirt", true) end
	if classicShirt then
		local old = char:FindFirstChildOfClass("Shirt"); if old then old:Destroy() end
		local s = Instance.new("Shirt"); s.Name = "ForcedShirt"
		s.ShirtTemplate = classicShirt.ShirtTemplate; s.Parent = char
		obj:Destroy(); return
	end
	local ugc = obj:IsA("Accessory") and obj or (obj:IsA("Model") and obj:FindFirstChildWhichIsA("Accessory", true))
	if ugc then ugc.Parent = char; weldAccessory(ugc, char) end
end
local function forceAnyPants(char)
	local ok, obj = pcall(function() return game:GetObjects("rbxassetid://" .. SKIN_PANTS)[1] end)
	if not ok or not obj then return end
	local classicPants
	if obj:IsA("Pants") then classicPants = obj
	elseif obj:IsA("Model") then classicPants = obj:FindFirstChildWhichIsA("Pants", true) end
	if classicPants then
		local old = char:FindFirstChildOfClass("Pants"); if old then old:Destroy() end
		local p = Instance.new("Pants"); p.Name = "ForcedPants"
		p.PantsTemplate = classicPants.PantsTemplate; p.Parent = char
		obj:Destroy(); return
	end
	local ugc = obj:IsA("Accessory") and obj or (obj:IsA("Model") and obj:FindFirstChildWhichIsA("Accessory", true))
	if ugc then ugc.Parent = char; weldAccessory(ugc, char) end
end
local function applyNormalLegColors(char)
	local bc = char:FindFirstChildOfClass("BodyColors") or Instance.new("BodyColors", char)
	bc.LeftLegColor = bc.TorsoColor; bc.RightLegColor = bc.TorsoColor
end
local function applyV2Morph(char)

if not Gojo then return end
local morphFolder = Gojo:FindFirstChild("The Strongest Of Today Morph", true)
if not morphFolder then

for _, d in ipairs(char:GetDescendants()) do
if d:IsA("Accessory") or d:IsA("Pants") or d:IsA("Shirt") or d:IsA("ShirtGraphic") or d:IsA("Decal") or d:IsA("CharacterMesh") or d.Name=="Container" then
pcall(function() d:Destroy() end)
end
end
for _, id in ipairs(SKIN_ACCS) do loadAccessory(id, char) end
applyNormalLegColors(char)
forceAnyShirt(char)
forceAnyPants(char)
return
end

for _, d in ipairs(char:GetDescendants()) do
if d:IsA("Accessory") or d:IsA("Pants") or d:IsA("Shirt") or d:IsA("ShirtGraphic") or d:IsA("Decal") or d:IsA("CharacterMesh") or d.Name=="Container" then
pcall(function() d:Destroy() end)
end
end

for _, item in ipairs(morphFolder:GetChildren()) do
local bodyPart = char:FindFirstChild(item.Name)
if bodyPart and item:FindFirstChild("Container") then
local container = item.Container:Clone()
container.Parent = bodyPart
local w = Instance.new("Weld", container)
w.Part0 = container; w.Part1 = bodyPart
bodyPart.Transparency = 1
elseif item:IsA("Shirt") or item:IsA("Pants") or item:IsA("Accessory") or item:IsA("CharacterMesh") or item:IsA("Decal") then
local clone = item:Clone()
clone.Parent = char
if clone:IsA("Accessory") then weldAccessory(clone, char) end
end
end
end
local function setupCharacter(char)
applyV2Morph(char)

char.DescendantRemoving:Connect(function(d)
if d:IsA("Shirt") or d:IsA("Pants") then
task.defer(function() pcall(function() applyV2Morph(char) end) end)
end
end)
char:SetAttribute("UltimateName","THE STRONGEST OF TODAY")
char:GetAttributeChangedSignal("UltimateName"):Connect(function()
char:SetAttribute("UltimateName","THE STRONGEST OF TODAY")
end)
end
LocalPlayer.CharacterAdded:Connect(function(char)
	char:WaitForChild("Humanoid")
	setupCharacter(char)
end)
if LocalPlayer.Character then
	task.delay(0.5, function() setupCharacter(LocalPlayer.Character) end)
end

task.spawn(function()
local p=game.Players.LocalPlayer
local g=p:WaitForChild("PlayerGui")
local t=g:WaitForChild("TopbarPlus",5)
if not t then return end
local c=t:WaitForChild("TopbarContainer",5)
local u=c:WaitForChild("UnnamedIcon",5)
local d=u:WaitForChild("DropdownContainer",5)
local f=d:WaitForChild("DropdownFrame",5)
local h=f:WaitForChild("Bald",5)
local b=h:WaitForChild("IconButton",5)
local l=b:WaitForChild("IconLabel",5)
local i=b:WaitForChild("IconImage",5)
local function r()
l.Text="Honored One"
i.Image="rbxassetid://15029401778"
end
l:GetPropertyChangedSignal("Text"):Connect(r)
r()
end)

task.spawn(function()
local pg = LocalPlayer:WaitForChild("PlayerGui")
local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local rArm = character:FindFirstChild("Right Arm")
local lArm = character:FindFirstChild("Left Arm")
local torso = character:FindFirstChild("Torso")

local sg = Instance.new("ScreenGui"); sg.Name = "CEToggle"; sg.ResetOnSpawn = false; sg.IgnoreGuiInset = true; sg.Parent = pg

local btn = Instance.new("TextButton", sg)
btn.Size = UDim2.new(0, 180, 0, 36)
btn.Position = UDim2.new(0.5, -90, 0, 8)
btn.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
btn.BorderSizePixel = 0
btn.Text = "✦ CURSED ENERGY: OFF"
btn.TextColor3 = Color3.fromRGB(80, 140, 255)
btn.Font = Enum.Font.GothamBold
btn.TextSize = 13
btn.AutoButtonColor = false

local corner = Instance.new("UICorner", btn); corner.CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", btn); stroke.Color = Color3.fromRGB(0, 100, 255); stroke.Thickness = 1.5

local ceActive = false
local ceConnections = {}
local ceClones = {}

local function stopCE()
for _, conn in pairs(ceConnections) do pcall(function() conn:Disconnect() end) end
ceConnections = {}
for _, clone in pairs(ceClones) do pcall(function() clone:Destroy() end) end
ceClones = {}
end

local function startCE()
stopCE()
local blueColor = ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(0,120,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(80,200,255))}

pcall(function()
local L = game.ReplicatedStorage.Emotes.cursedEnergy
local cr = L:Clone(); cr.Parent = rArm; cr.CFrame = rArm.CFrame*CFrame.new(0,-0.8,0); cr.Anchored = false
local wr = Instance.new("WeldConstraint"); wr.Parent = cr; wr.Part0 = rArm; wr.Part1 = cr
for _,c in ipairs(cr:GetChildren()) do if c:IsA("ParticleEmitter") then c.Enabled = true end end
table.insert(ceClones, cr)
local cl = L:Clone(); cl.Parent = lArm; cl.CFrame = lArm.CFrame*CFrame.new(0,-0.8,0); cl.Anchored = false
local wl = Instance.new("WeldConstraint"); wl.Parent = cl; wl.Part0 = lArm; wl.Part1 = cl
for _,c in ipairs(cl:GetChildren()) do if c:IsA("ParticleEmitter") then c.Enabled = true end end
table.insert(ceClones, cl)
end)

pcall(function()
local fx1 = game.ReplicatedStorage.Resources.FiveSeasonsFX["CharFX"].ArmBurst.Attachment:Clone()
fx1.Parent = rArm
local w1 = Instance.new("WeldConstraint"); w1.Parent = fx1; w1.Part0 = rArm; w1.Part1 = fx1
for _,c in ipairs(fx1:GetDescendants()) do if c:IsA("ParticleEmitter") then c.Color = blueColor; c.Enabled = true end end
table.insert(ceClones, fx1)
local fx2 = game.ReplicatedStorage.Resources.FiveSeasonsFX["CharFX"].ArmBurst.Attachment:Clone()
fx2.Parent = lArm
local w2 = Instance.new("WeldConstraint"); w2.Parent = fx2; w2.Part0 = lArm; w2.Part1 = fx2
for _,c in ipairs(fx2:GetDescendants()) do if c:IsA("ParticleEmitter") then c.Color = blueColor; c.Enabled = true end end
table.insert(ceClones, fx2)
end)

pcall(function()
local shade = game.ReplicatedStorage.Emotes.BackgroundCrashoutVfx.Shade:Clone()
shade.Parent = torso; shade.CFrame = torso.CFrame*CFrame.new(0,0.4,0)
local wt = Instance.new("WeldConstraint"); wt.Parent = shade; wt.Part0 = torso; wt.Part1 = shade
for _,c in ipairs(shade:GetChildren()) do if c:IsA("ParticleEmitter") then c.Color = ColorSequence.new(Color3.fromRGB(0,120,255)); c.Enabled = true end end
table.insert(ceClones, shade)
end)
end

btn.MouseButton1Click:Connect(function()
ceActive = not ceActive
if ceActive then
btn.Text = "✦ CURSED ENERGY: ON"
btn.TextColor3 = Color3.fromRGB(0, 200, 255)
stroke.Color = Color3.fromRGB(0, 200, 255)
btn.BackgroundColor3 = Color3.fromRGB(0, 20, 60)
startCE()
else
btn.Text = "✦ CURSED ENERGY: OFF"
btn.TextColor3 = Color3.fromRGB(80, 140, 255)
stroke.Color = Color3.fromRGB(0, 100, 255)
btn.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
stopCE()
end
end)
end)
