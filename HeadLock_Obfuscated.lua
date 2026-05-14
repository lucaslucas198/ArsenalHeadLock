local _s=string.char
local _0x1=game:GetService(_s(80,108,97,121,101,114,115))
local _0x2=game:GetService(_s(82,117,110,83,101,114,118,105,99,101))
local _0x3=game:GetService(_s(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0x4=game:GetService(_s(87,111,114,107,115,112,97,99,101))
local _q1=_0x1.LocalPlayer
local _q2=loadstring(game:HttpGet(_s(104,116,116,112,115,58,47,47,115,105,114,105,117,115,46,109,101,110,117,47,114,97,121,102,105,101,108,100)))()
local _q3=_q2:CreateWindow({Name=_s(83,99,114,105,112,116,105,110,103,72,117,98,32,124,32,72,101,97,100,76,111,99,107),LoadingTitle=_s(83,99,114,105,112,116,105,110,103,72,117,98,32,72,101,97,100,76,111,99,107),LoadingSubtitle=_s(65,114,115,101,110,97,108),ConfigurationSaving={Enabled=true,FolderName=_s(83,99,114,105,112,116,105,110,103,72,117,98),FileName=_s(72,101,97,100,76,111,99,107)},Discord={Enabled=true,Invite=_s(85,77,113,56,110,117,81,100,98,88),RememberJoins=true},KeySystem=false})
local _q4=_q3:CreateTab(_s(72,101,97,100,76,111,99,107),4483362458)
local _q5={_s(69,110,97,98,108,101,100)..""..""=false,[_s(72,111,108,100,82,77,66)]=false,[_s(84,101,97,109,67,104,101,99,107)]=true,[_s(87,97,108,108,67,104,101,99,107)]=true}
local _q5={Enabled=false,HoldRMB=false,TeamCheck=true,WallCheck=true}
local _q6=false
_0x2.RenderStepped:Connect(function()
if _q6 then _0x3.MouseBehavior=Enum.MouseBehavior.Default end
end)
_0x3.InputBegan:Connect(function(_r1,_r2)
if _r2 then return end
if _r1.KeyCode==Enum.KeyCode.T then
_q6=not _q6
if not _q6 then _0x3.MouseBehavior=Enum.MouseBehavior.LockCenter end
end
end)
local function _q7(_r3)
local _r4=_r3.Character
if not _r4 then return false end
local _r5=_r4:FindFirstChildOfClass(_s(72,117,109,97,110,111,105,100))
return _r5 and _r5.Health>0
end
local function _q8()
local _r6=_0x4.CurrentCamera
local _r7=_q1.Character
local _r8,_r9=nil,math.huge
for _,_ra in ipairs(_0x1:GetPlayers()) do
if _ra==_q1 then continue end
if _q5.TeamCheck and _ra.Team==_q1.Team then continue end
if not _q7(_ra) then continue end
local _rb=_ra.Character
if not _rb then continue end
local _rc=_rb:FindFirstChild(_s(72,101,97,100))
if not _rc then continue end
if _q5.WallCheck then
local _rd=RaycastParams.new()
_rd.FilterType=Enum.RaycastFilterType.Exclude
_rd.FilterDescendantsInstances={_r7 or Instance.new(_s(77,111,100,101,108)),_rb}
local _re=_r6.CFrame.Position
local _rf=_0x4:Raycast(_re,_rc.Position-_re,_rd)
if _rf then continue end
end
local _rg=(_rc.Position-_r6.CFrame.Position).Magnitude
if _rg<_r9 then _r9=_rg;_r8=_rc end
end
return _r8
end
_0x2.RenderStepped:Connect(function()
if not _q5.Enabled then return end
if _q5.HoldRMB and not _0x3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then return end
local _rh=_q8()
if not _rh then return end
local _ri=_0x4.CurrentCamera
_ri.CFrame=CFrame.lookAt(_ri.CFrame.Position,_rh.Position)
end)
_q4:CreateToggle({Name=_s(72,101,97,100,76,111,99,107),CurrentValue=false,Flag=_s(72,101,97,100,76,111,99,107,69,110,97,98,108,101,100),Callback=function(_v) _q5.Enabled=_v end})
_q4:CreateToggle({Name=_s(72,111,108,100,32,82,77,66,32,116,111,32,65,99,116,105,118,97,116,101),CurrentValue=false,Flag=_s(72,111,108,100,82,77,66),Callback=function(_v) _q5.HoldRMB=_v end})
_q4:CreateToggle({Name=_s(84,101,97,109,32,67,104,101,99,107),CurrentValue=true,Flag=_s(84,101,97,109,67,104,101,99,107),Callback=function(_v) _q5.TeamCheck=_v end})
_q4:CreateToggle({Name=_s(87,97,108,108,32,67,104,101,99,107),CurrentValue=true,Flag=_s(87,97,108,108,67,104,101,99,107),Callback=function(_v) _q5.WallCheck=_v end})
_q2:LoadConfiguration()
