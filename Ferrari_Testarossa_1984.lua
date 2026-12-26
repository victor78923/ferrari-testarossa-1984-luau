-- Ferrari Testarossa 1984 - versao corrigida para LocalScript em StarterPlayerScripts
local Players=game:GetService('Players')
local player=Players.LocalPlayer
local character=player.Character or player.CharacterAdded:Wait()
local root=character:WaitForChild('HumanoidRootPart')
local head=character:WaitForChild('Head')
local S=2
local red=Color3.fromRGB(205,9,22)
local shine=Color3.fromRGB(230,18,29)
local darkred=Color3.fromRGB(130,5,14)
local black=Color3.fromRGB(14,14,17)
local tire=Color3.fromRGB(24,24,27)
local silver=Color3.fromRGB(185,190,195)
local glass=Color3.fromRGB(29,49,65)
local cream=Color3.fromRGB(190,170,145)
local old=workspace:FindFirstChild('Testarossa_'..player.UserId)
if old then old:Destroy() end
local model=Instance.new('Model')
model.Name='Testarossa_'..player.UserId
model.Parent=workspace
local dir=root.CFrame.LookVector
local flat=Vector3.new(dir.X,0,dir.Z)
if flat.Magnitude<.01 then flat=Vector3.new(0,0,-1) end
-- O ponto mais baixo do carro fica aproximadamente 0.15 studs acima da cabeca.
local origin=head.Position+Vector3.new(0,head.Size.Y/2+0.15,0)
local base=CFrame.lookAt(origin,origin+flat.Unit)
local saved={}
local ghost=false
local selected=nil
local function piece(name,x,y,z,sx,sy,sz,color,shape,rx,ry,rz,alpha,material)
 local p=Instance.new('Part')
 p.Name=name
 p.Size=Vector3.new(sx,sy,sz)*S
 p.CFrame=base*CFrame.new(x*S,y*S,z*S)*CFrame.Angles(math.rad(rx or 0),math.rad(ry or 0),math.rad(rz or 0))
 p.Shape=shape or Enum.PartType.Block
 p.Color=color or red
 p.Material=material or Enum.Material.SmoothPlastic
 p.Transparency=alpha or 0
 p.Anchored=true
 p.CanCollide=false
 p.CanTouch=false
 p.TopSurface=Enum.SurfaceType.Smooth
 p.BottomSurface=Enum.SurfaceType.Smooth
 p.Parent=model
 saved[p]={p.Transparency,p.CanCollide}
 return p
end
local function ball(n,x,y,z,sx,sy,sz,c)
 return piece(n,x,y,z,sx,sy,sz,c,Enum.PartType.Ball)
end
local function line(n,a,b,width,color)
 local d=b-a
 if d.Magnitude<.001 then return end
 local p=Instance.new('Part')
 p.Name=n
 p.Size=Vector3.new(width*S,width*S,d.Magnitude*S)
 local mid=(a+b)/2
 p.CFrame=base*CFrame.lookAt(mid*S,(mid+d)*S)
 p.Color=color
 p.Material=Enum.Material.Metal
 p.Anchored=true
 p.CanCollide=false
 p.CanTouch=false
 p.Parent=model
 saved[p]={0,false}
 return p
end
-- Carroceria baixa, nariz comprido e traseira larga.
piece('Assoalho',0,.38,0,4.05,.16,8.55,black)
piece('Chassi central',0,.69,0,3.55,.38,7.85,darkred)
piece('Nariz frontal',0,.91,-3.35,4.03,.35,2.18,red)
piece('Capo inclinado',0,1.13,-3.18,3.87,.13,2.45,red,-0, -3)
for i=0,10 do
 local k=i/10
 piece('Contorno capo '..i,0,1.19+k*.11,-4.15+i*.195,3.75+math.sin(k*math.pi)*.16,.04,.21,shine)
end
piece('Parachoque dianteiro',0,.58,-4.46,4.15,.22,.22,black)
piece('Spoiler dianteiro',0,.43,-4.43,4.22,.11,.32,black)
for _,side in ipairs({-1,1}) do
 piece('Farol escamoteavel fechado',side*1.26,1.27,-3.55,.82,.055,.8,red)
 piece('Pisca dianteiro',side*1.65,.82,-4.48,.43,.14,.06,Color3.fromRGB(255,150,25),nil,0,0,0,0,Enum.Material.Neon)
 -- Laterais separadas das rodas: nada de esfera cobrindo o pneu.
 piece('Porta',side*1.94,1.14,-.52,.12,.78,1.95,red)
 piece('Macaneta',side*2.015,1.36,.07,.035,.065,.27,black)
 piece('Saia lateral',side*1.97,.49,-.15,.17,.16,2.5,darkred)
 piece('Fundo entrada lateral',side*2.11,1.12,1.42,.055,.77,2.28,black)
 for i=0,6 do
  piece('Aleta horizontal '..side..' '..i,side*2.16,.78+i*.11,1.38+i*.05,.075,.045,2.34-i*.08,red)
 end
 piece('Ombro traseiro',side*1.88,1.63,2.72,.63,.22,2.42,red)
 piece('Lateral traseira',side*1.98,1.19,3.55,.29,.48,1.28,red)
 -- Para-lamas superiores em segmentos, com abertura para os pneus.
 for _,z in ipairs({-2.8,2.65}) do
  local r=z<0 and .82 or .9
  local x=side*(z<0 and 1.96 or 2.13)
  for i=0,11 do
   local a=math.pi*i/12
   local b=math.pi*(i+1)/12
   line('Borda arco roda',Vector3.new(x+side*.12,.82+math.sin(a)*(r+.11),z+math.cos(a)*(r+.11)),Vector3.new(x+side*.12,.82+math.sin(b)*(r+.11),z+math.cos(b)*(r+.11)),.09,red)
  end
 end
end
-- Cabine e vidros: eixo Y da placa acompanha a inclinacao real.
piece('Piso interno',0,1.01,-.25,3.35,.09,2.9,black)
piece('Painel',0,1.5,-1.59,3.4,.32,.42,black)
piece('Console central',0,1.2,-.18,.4,.24,1.5,black)
for _,side in ipairs({-1,1}) do
 piece('Banco assento',side*.83,1.17,.25,1,.2,1.05,cream)
 piece('Banco encosto',side*.83,1.73,.74,1,.95,.19,cream,-12)
 piece('Apoio cabeca',side*.83,2.25,.87,.7,.35,.2,cream)
end
piece('Parabrisa inclinado corretamente',0,2.11,-1.22,3.36,1.5,.065,glass,nil,42,0,0,.32,Enum.Material.Glass)
piece('Teto',0,2.75,.03,3.13,.12,1.51,red)
piece('Vidro traseiro inclinado corretamente',0,2.14,1.15,3.06,1.29,.065,glass,nil,-38,0,0,.37,Enum.Material.Glass)
for _,side in ipairs({-1,1}) do
 line('Coluna A',Vector3.new(side*1.85,1.53,-1.77),Vector3.new(side*1.55,2.73,-.72),.095,black)
 line('Coluna B',Vector3.new(side*1.78,1.57,.59),Vector3.new(side*1.55,2.7,.73),.1,black)
 piece('Vidro lateral',side*1.7,2.1,-.25,.06,.75,1.42,glass,nil,0,0,side*9,.37,Enum.Material.Glass)
 ball('Retrovisor',side*2.21,1.88,-1.43,.52,.22,.32,red)
 piece('Espelho retrovisor',side*2.21,1.88,-1.25,.4,.15,.025,silver)
end
line('Moldura superior',Vector3.new(-1.55,2.73,-.72),Vector3.new(1.55,2.73,-.72),.08,black)
-- Volante visivel.
local vc=Vector3.new(-.85,1.77,-1.18)
for i=0,19 do
 local a=i*math.pi/10
 local b=(i+1)*math.pi/10
 line('Aro volante',vc+Vector3.new(math.cos(a)*.34,math.sin(a)*.34,0),vc+Vector3.new(math.cos(b)*.34,math.sin(b)*.34,0),.065,black)
end
for i=0,2 do
 local a=i*math.pi*2/3
 line('Raio volante',vc,vc+Vector3.new(math.cos(a)*.31,math.sin(a)*.31,0),.05,silver)
end
ball('Centro volante',vc.X,vc.Y,vc.Z,.15,.15,.08,black)
-- Tampa do motor e traseira.
piece('Base traseira',0,1.04,3.08,4.24,.48,2.65,red)
piece('Tampa motor',0,1.78,2.68,3.43,.11,2.05,red)
for i=0,11 do piece('Grelha tampa motor',0,1.86,1.79+i*.145,3.03,.04,.07,black) end
piece('Borda aerofolio integrado',0,1.86,4.03,4.22,.16,.44,red)
piece('Painel traseiro',0,1.12,4.28,4.35,.65,.16,black)
piece('Parachoque traseiro',0,.64,4.4,4.52,.24,.23,black)
for _,side in ipairs({-1,1}) do
 for i=0,4 do
  piece('Lanterna traseira',side*(.42+i*.36),1.2,4.39,.31,.31,.045,i==0 and Color3.fromRGB(255,140,20) or Color3.fromRGB(215,10,22),nil,0,0,0,0,Enum.Material.Neon)
 end
 for i=1,2 do
  -- Cano de escape com eixo longitudinal Z.
  piece('Escape',side*(1.12+i*.34),.39,4.45,.19,.19,.37,silver,Enum.PartType.Cylinder,90)
 end
end
for i=0,4 do piece('Grade traseira',0,.88+i*.12,4.45,4.06,.035,.055,black) end
-- RODAS: Cylinder usa eixo Y; rotacao Z=90 deixa eixo transversal X.
local function wheel(side,z,r)
 local x=side*(z<0 and 2.04 or 2.18)
 local function disk(name,offset,diameter,thickness,color)
  return piece(name,x+side*offset,.82,z,diameter,thickness,diameter,color,Enum.PartType.Cylinder,0,0,90)
 end
 disk('Pneu preto',0,r*2,.45,tire)
 disk('Borda pneu',.245,r*1.86,.055,black)
 disk('Aro prata',.28,r*1.47,.075,silver)
 disk('Miolo escuro',.325,r*1.22,.085,black)
 local c=Vector3.new(x+side*.39,.82,z)
 for i=0,4 do
  local a=i*math.pi*2/5
  line('Raio da roda',c,c+Vector3.new(0,math.cos(a)*r*.56,math.sin(a)*r*.56),.13,silver)
 end
 disk('Calota vermelha',.41,.24,.085,red)
end
for _,side in ipairs({-1,1}) do wheel(side,-2.8,.82);wheel(side,2.65,.9) end
piece('Emblema dianteiro',0,1.29,-3.77,.26,.035,.3,Color3.fromRGB(245,205,40))
piece('Emblema traseiro',0,1.53,4.4,.24,.24,.035,Color3.fromRGB(245,205,40))
local function refresh()
 for p,v in pairs(saved) do
  if p.Parent then
   p.Transparency=ghost and (p==selected and 0 or .5) or v[1]
   p.CanCollide=ghost and false or v[2]
  end
 end
end
for p in pairs(saved) do
 local detector=Instance.new('ClickDetector')
 detector.MaxActivationDistance=1000
 detector.Parent=p
 detector.MouseClick:Connect(function() selected=p;refresh();p.Transparency=0 end)
end
local pg=player:WaitForChild('PlayerGui')
local prior=pg:FindFirstChild('FerrariUI')
if prior then prior:Destroy() end
local ui=Instance.new('ScreenGui')
ui.Name='FerrariUI';ui.ResetOnSpawn=false;ui.Parent=pg
local button=Instance.new('TextButton')
button.Size=UDim2.fromOffset(190,55)
button.Position=UDim2.new(.5,-95,0,20)
button.Text='MODO FANTASMA'
button.TextScaled=true
button.Font=Enum.Font.GothamBold
button.TextColor3=Color3.new(1,1,1)
button.BackgroundColor3=Color3.fromRGB(150,0,15)
button.Parent=ui
local corner=Instance.new('UICorner')
corner.CornerRadius=UDim.new(0,12)
corner.Parent=button
button.Activated:Connect(function()
 ghost=not ghost
 button.Text=ghost and 'DESATIVAR FANTASMA' or 'MODO FANTASMA'
 button.BackgroundColor3=ghost and Color3.fromRGB(25,120,180) or Color3.fromRGB(150,0,15)
 refresh()
end)
print('Testarossa corrigida: rodas, vidros e altura acima da cabeca')