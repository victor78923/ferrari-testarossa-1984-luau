-- Ferrari Testarossa 1984 | LocalScript em StarterPlayerScripts
local Players=game:GetService('Players')
local pl=Players.LocalPlayer
local root=(pl.Character or pl.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
local old=workspace:FindFirstChild('Testarossa_'..pl.UserId)
if old then old:Destroy() end
local m=Instance.new('Model');m.Name='Testarossa_'..pl.UserId;m.Parent=workspace
local dir=root.CFrame.LookVector;dir=Vector3.new(dir.X,0,dir.Z)
if dir.Magnitude<.01 then dir=Vector3.new(0,0,-1) end
local base=CFrame.lookAt(root.Position+Vector3.new(0,18,0),root.Position+Vector3.new(0,18,0)+dir.Unit)
local red=Color3.fromRGB(200,8,20);local black=Color3.fromRGB(16,16,19);local metal=Color3.fromRGB(185,190,195)
local saved={};local ghost=false;local selected=nil
local function piece(n,x,y,z,sx,sy,sz,color,shape,rx,ry,rz,alpha)
 local p=Instance.new('Part');p.Name=n;p.Size=Vector3.new(sx,sy,sz)*2
 p.CFrame=base*CFrame.new(x*2,y*2,z*2)*CFrame.Angles(math.rad(rx or 0),math.rad(ry or 0),math.rad(rz or 0))
 p.Shape=shape or Enum.PartType.Block;p.Color=color or red;p.Material=Enum.Material.SmoothPlastic
 p.Transparency=alpha or 0;p.Anchored=true;p.CanCollide=false;p.CanTouch=false;p.Parent=m
 saved[p]={p.Transparency,p.CanCollide};return p
end
local function bar(n,a,b,t,c)
 local d=b-a;if d.Magnitude<.001 then return end
 local p=Instance.new('Part');p.Name=n;p.Size=Vector3.new(t*2,t*2,d.Magnitude*2)
 p.CFrame=base*CFrame.lookAt((a+b), (a+b)+d)*CFrame.new(0,0,0)
 -- The points are in model coordinates, so apply the scaled local transform.
 p.CFrame=base*CFrame.lookAt((a+b), (a+b)+d)
 p.Color=c;p.Anchored=true;p.CanCollide=false;p.Parent=m;saved[p]={0,false}
end
piece('Chassi',0,.7,0,4.1,.5,8.4,black)
piece('Frente baixa',0,1,-3.2,4.1,.6,2.5,red,Enum.PartType.Wedge,0,180)
piece('Capo',0,1.3,-2.95,3.9,.12,2.3,red)
piece('Spoiler dianteiro',0,.5,-4.4,4.2,.2,.3,black)
for _,s in ipairs({-1,1}) do
 piece('Paralama dianteiro',s*1.8,1,-2.8,.9,.9,1.7,red,Enum.PartType.Ball)
 piece('Farol escamoteavel',s*1.25,1.4,-3.5,.8,.06,.8,red)
 piece('Porta',s*2.05,1.15,-.5,.15,.8,2.1,red)
 piece('Entrada de ar',s*2.2,1.1,1.35,.08,.9,2.9,black)
 for i=0,7 do piece('Aleta lateral',s*2.28,.73+i*.115,1.35+i*.045,.12,.055,2.8-i*.07,red) end
 piece('Paralama traseiro',s*2,1.1,2.7,1.05,1.2,2,red,Enum.PartType.Ball)
 piece('Ombro traseiro',s*2,1.45,2.7,.55,.5,2.6,red)
 piece('Vidro lateral',s*1.76,2.1,-.25,.06,.77,1.55,Color3.fromRGB(25,45,60),nil,0,0,s*10,.4)
 piece('Retrovisor',s*2.3,1.9,-1.4,.62,.25,.34,red,Enum.PartType.Ball)
 piece('Assento',s*.85,1.2,.25,1.05,.22,1.15,Color3.fromRGB(195,171,143))
 piece('Encosto',s*.85,1.75,.75,1.05,1.05,.22,Color3.fromRGB(195,171,143),nil,-12)
end
piece('Painel',0,1.5,-1.65,3.5,.35,.5,black)
piece('Parabrisa',0,2.12,-1.25,3.55,1.36,.075,Color3.fromRGB(25,45,60),nil,-34,0,0,.35)
piece('Teto',0,2.74,.05,3.25,.14,1.58,red)
piece('Vidro traseiro',0,2.3,1.12,3.1,.85,.075,Color3.fromRGB(25,45,60),nil,35,0,0,.4)
piece('Tampa motor',0,1.81,2.65,3.65,.13,2.1,red)
for i=0,11 do piece('Grelha motor',0,1.9,1.78+i*.145,3.12,.045,.075,black) end
piece('Aerofolio integrado',0,1.83,4.03,4.35,.16,.48,red)
piece('Painel traseiro',0,1.1,4.3,4.45,.8,.18,black)
piece('Parachoque traseiro',0,.62,4.4,4.65,.27,.25,black)
for _,s in ipairs({-1,1}) do
 for i=0,4 do piece('Lanterna',s*(.42+i*.36),1.2,4.4,.31,.34,.045,Color3.fromRGB(210,15,25)) end
 for _,z in ipairs({-2.8,2.65}) do
  local x=s*(z<0 and 2.03 or 2.22);local r=z<0 and .82 or .9
  piece('Pneu',x,.82,z,r*2,r*2,.43,black,Enum.PartType.Cylinder)
  piece('Aro metalico',x+s*.28,.82,z,r*1.45,r*1.45,.07,metal,Enum.PartType.Cylinder)
  piece('Centro da roda',x+s*.34,.82,z,.3,.3,.09,red,Enum.PartType.Cylinder)
  for i=0,4 do
   local a=i*math.pi*2/5
   piece('Raio',x+s*.39,.82+math.cos(a)*r*.3,z+math.sin(a)*r*.3,.08,r*.65,.09,metal,nil,0,0,-i*72)
  end
 end
end
piece('Emblema dianteiro',0,1.4,-3.7,.29,.04,.35,Color3.fromRGB(245,205,40))
local function update()
 for p,v in pairs(saved) do if p.Parent then p.Transparency=ghost and (p==selected and 0 or .5) or v[1];p.CanCollide=ghost and false or v[2] end end
end
for p in pairs(saved) do
 local d=Instance.new('ClickDetector');d.MaxActivationDistance=1000;d.Parent=p
 d.MouseClick:Connect(function() selected=p;update();p.Transparency=0 end)
end
local pg=pl:WaitForChild('PlayerGui');local prior=pg:FindFirstChild('FerrariUI');if prior then prior:Destroy() end
local ui=Instance.new('ScreenGui');ui.Name='FerrariUI';ui.ResetOnSpawn=false;ui.Parent=pg
local b=Instance.new('TextButton');b.Size=UDim2.fromOffset(190,55);b.Position=UDim2.new(.5,-95,0,20)
b.Text='MODO FANTASMA';b.TextScaled=true;b.Font=Enum.Font.GothamBold;b.TextColor3=Color3.new(1,1,1)
b.BackgroundColor3=Color3.fromRGB(150,0,15);b.Parent=ui
Instance.new('UICorner',b).CornerRadius=UDim.new(0,12)
b.Activated:Connect(function() ghost=not ghost;b.Text=ghost and 'DESATIVAR FANTASMA' or 'MODO FANTASMA';update() end)
print('Ferrari Testarossa criada')