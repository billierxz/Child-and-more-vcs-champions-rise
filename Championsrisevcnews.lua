
-- CHAMPIONS RISE VOICELINES - V22 CHILD - DELTA
-- DELTA SAFE: NO usa gethui(), NO usa syn.protect_gui, NO usa CoreGui para la GUI, NO llama directo a funciones de executor sin checar type=="function"
-- Si Delta no tiene una funcion, se usa PlayerGui / solo globo, nunca se llama a nil.
-- by billierxz
-- Tabs: CHILD / ZATANNA / AGATHA / COLOR GLOB
-- CHILD: Clap (76928116463481) + Pretty/Burn/You cant kill me (80634630789945) + Fun (118882565158512) + Are you though (98510301162227) + Are you really (94427307863066)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer
local getasset = nil
-- DELTA: getcustomasset si existe, si no, nil y se usa solo globo (nunca se llama a nil)
if type(getcustomasset)=="function" then getasset=getcustomasset elseif type(getsynasset)=="function" then getasset=getsynasset end
local function safeGetAsset(path) if type(getasset)=="function" then local ok,res=pcall(getasset,path) if ok then return res end end return nil end
local copyToClipboard = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or function(...) end -- V18 FIX: nunca nil, si no hay clipboard no rompe
local SAVE_FILE = "ChampionsRiseVoicelines_V22.json"
local VolumeData = {} local CustomQuoteEdits = {} local VoicelinesActivas = true local VfxActivos = true local SoloMisVoces = false
local STAR_EMBLEM_URL = "https://i.postimg.cc/brck1DN4/1000331975-Photoroom.png"
local ENERGY_BEAM_URL = "https://i.postimg.cc/Y2RQv9wp/1000331989-Photoroom.png"
local GITHUB_BASE = "https://raw.githubusercontent.com/billierxz/Champions-rise-Vcs/main/"
local BEAM_POS = UDim2.new(0.5575, 0, 0.3350, 0) local BEAM_SIZE = UDim2.new(1.5276, 0, 13.8182, 0)
local COLOR_CELESTE = Color3.fromRGB(142, 228, 255) local COLOR_ROJO = Color3.fromRGB(240, 36, 56) local COLOR_VIOLETA = Color3.fromRGB(185, 125, 255)
local SHIELD_DEEP_CYAN = Color3.fromRGB(12, 36, 62) local SHIELD_MID_BLUE = Color3.fromRGB(24, 68, 102) local SHIELD_CRIMSON = Color3.fromRGB(58, 14, 30) local SHIELD_SEPARATOR = Color3.fromRGB(22, 56, 110)
local GLOBAL_PALETTE = {COLOR_CELESTE, COLOR_ROJO, COLOR_VIOLETA}
local loadedImageCache = {}
local function isValidImageBody(body) if type(body) ~= "string" or #body < 500 then return false end local head = body:sub(1,32):lower() if head:find("<html") or head:find("<!doctype") then return false end return true end
local function applySafeWebImage(imageLabel, url, fileName)
 if not imageLabel then return end if loadedImageCache[fileName] then pcall(function() imageLabel.Image = loadedImageCache[fileName] end) return end
 task.spawn(function() local assetPath=nil pcall(function() if isfile and isfile(fileName) and readfile and getasset then local d=readfile(fileName) if isValidImageBody(d) then assetPath=safeGetAsset(fileName) end end end)
  if not assetPath then local _reqFns={} if type(http_request)=="function" then table.insert(_reqFns,http_request) end if type(syn)=="table" and type(syn.request)=="function" then table.insert(_reqFns,syn.request) end if type(request)=="function" then table.insert(_reqFns,request) end for _,fn in ipairs(_reqFns) do if not assetPath and fn and writefile
and getasset then pcall(function() local res=fn({Url=url,Method="GET",Headers={["User-Agent"]="Mozilla/5.0"}}) if res and isValidImageBody(res.Body) then writefile(fileName,res.Body) assetPath=safeGetAsset(fileName) end end) end end if not assetPath then pcall(function() if writefile and getasset then local b=game:HttpGet(url) if isValidImageBody(b)
then writefile(fileName,b) assetPath=safeGetAsset(fileName) end end end) end end
  if assetPath then loadedImageCache[fileName]=assetPath pcall(function() if imageLabel and imageLabel.Parent then imageLabel.Image=assetPath end end) end end)
end
local CustomGlobeHex=nil local CustomGlobeName="Color Personalizado" local CustomGlobeColor=nil local SavedGlobeColors={}
local function parseHexColor(hexStr) if type(hexStr)~="string" then return nil,nil end local c=hexStr:gsub("^%s+",""):gsub("%s+$",""):gsub("^#","") if #c==3 then c=c:sub(1,1):rep(2)..c:sub(2,2):rep(2)..c:sub(3,3):rep(2) end if #c~=6 or not c:match("^[0-9a-fA-F]+$") then return nil,nil end return Color3.fromRGB(tonumber(c:sub(1,2),16),tonumber(c:sub(3,4),16),tonumber(c:sub(5,6),16)),"#"..c:upper()
end
local function getDefaultInnerColorSequence() return ColorSequence.new({ColorSequenceKeypoint.new(0.00,SHIELD_DEEP_CYAN),ColorSequenceKeypoint.new(0.35,SHIELD_MID_BLUE),ColorSequenceKeypoint.new(0.68,SHIELD_CRIMSON),ColorSequenceKeypoint.new(1.00,SHIELD_DEEP_CYAN)}) end
local function applyInnerColorToLayer(innerLayer) if not innerLayer then return end local g=innerLayer:FindFirstChild("InnerGrad") if CustomGlobeColor then if g then g.Enabled=false end for _,ch in ipairs(innerLayer:GetChildren()) do if ch:IsA("Frame") then ch.BackgroundColor3=CustomGlobeColor end end else if g then g.Color=getDefaultInnerColorSequence()
g.Enabled=true end for _,ch in ipairs(innerLayer:GetChildren()) do if ch:IsA("Frame") then ch.BackgroundColor3=Color3.fromRGB(255,255,255) end end end end


local function round1(n) n=tonumber(n) or 0 return math.floor(n*10+0.5)/10 end local function fmt1(n) return string.format("%.1f", round1(n)) end local CustomStepsEdits={} local CustomStepsAccum={} -- [key]=true si JUNTAR esta ON: I -> I can -> I can do better -- [id_clip]={{text="I",wait=2},{text="can do",wait=1},{text="better",wait=0}}
-- BURN EDITOR (TEMPORAL - NO QUITAR hasta acabar las 3 pestanas CHILD/ZATANNA/AGATHA)
-- Aqui guardas los tiempos que tu pones en el editor. El boton COPIAR copia todo esto.
local BurnConfig = {count=6, appearDelay=0.2, jumpTime=0.2, holdTime=0.4, gapTime=0.2, jumpForward=0.08, pulseScale=1.35, shakeAmount=0.04, flipAmount=18, shakeTimes=3, jumpHeight=0.05}

-- ==================== DATOS CHILD ====================
local EXTRA_ANIM_DATA = {
 {id=76928116463481, name="CHILD - Clap", char="CHILD", mode="cycle", group="main", cooldown=0,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/aa8fb3c70b47e8f49d9a09491dcee02865a6da15/clap%20child%20vcs%20pekabe.mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/89f091bdb05bed6bf8405169581e9a9700797020/clap%20child%20vcs%20i%20can%20do%20better.mp3"},
  displayNames={"peekaboo!","I can do better"},
  quotes={{t1="peekaboo!",start=0,split=0,t2=""},{t1="I can do better",start=0,split=0,t2=""}}, defaultVols={3.0,3.0}, nocancel={true,true}},
 -- Anim 80634630789945: 3 voicelines que se turnan
 {id=80634630789945, name="CHILD - Pretty / Burn / Cant Kill Me", char="CHILD", mode="cycle", group="main", cooldown=0,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/1f5de22ce4a96beaf3d45d6f947cdae533be63dd/separated_vocal_pretty__1_.mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/90cffb01fca93a325d7d2525966ee20c54f4c88c/tornado.mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/662ce730dec417bb3c0dbf7a6d4cbc908d2e79f0/tornado%20child.mp3"},
  displayNames={"Ohhh Pretty pretty pretty.","Burn burn burn burn!","You can't kill me.."},
  quotes={
   {t1="Ohhh",start=0,split=0.9,t2="Pretty pretty pretty."},
   {t1="Burn",start=0,split=0,t2=""},
   {t1="You can't kill me..",start=0,split=1.0,t2="You can't kill me!"},
  },
  defaultVols={3.0,3.0,3.0}, nocancel={true,true,true},
  -- solo el clip 2 (Burn) rebota: se marca por indice abajo en burnClip=2
  burnClip=2},
 -- Anim 118882565158512: cuando equipa hab de 3 habs
 {id=118882565158512, name="CHILD - Time To Have Fun", char="CHILD", mode="cycle", group="main", cooldown=6,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/d299fd486519a31d8a7708d701fb65a3b124c9a3/cuando%20equipa%20la%20hab%20de%203%20habs.mp3"},
  displayNames={"It's time to have some fun."},
  quotes={{t1="It's time to have some fun.",start=0,split=0,t2=""}}, defaultVols={3.0}, nocancel={true}},
 -- Are you though? - cooldown 6s: si se repite antes de 6s no suena, despues de 6s si
 {id=98510301162227, name="CHILD - Are You Though?", char="CHILD", mode="cycle", group="main", cooldown=6,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/fe63f2d9a9389c91996befc4002f36759b457a07/blast%201%20y%202.mp3"},
  displayNames={"Are you though?"},
  quotes={{t1="Are you though?",start=0,split=0,t2=""}}, defaultVols={3.0}, nocancel={true}},
 -- Are you really...? - cooldown 6s
 {id=94427307863066, name="CHILD - Are You Really?", char="CHILD", mode="cycle", group="main", cooldown=6,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/f3a5671aaa1a515e443c396201df845a18fc179d/blast%201%20y%202%20are%20you%20rlly.mp3"}, -- SIN AUDIO PASADO: solo globo, pega el mp3 aqui cuando lo tengas
  displayNames={"Are you really...?"},
  quotes={{t1="Are you really...?",start=0,split=0,t2=""}}, defaultVols={3.0}, nocancel={true}},
 -- Anim 78492451746838: 2 voicelines que se turnan
 {id=78492451746838, name="CHILD - That Ends Now / Too Perfect", char="CHILD", mode="cycle", group="main", cooldown=0,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/b77037e5ae23639a7e4c35b8b87546cde9f513de/fire%20ball.mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/aa5313026d7ec8fc8fe40f16b6616316a2e227e5/fire%20ball%20%281%29.mp3"},
  displayNames={"That ends now.","Too perfect."},
  quotes={{t1="That ends now.",start=0,split=0,t2=""},{t1="Too perfect.",start=0,split=0,t2=""}}, defaultVols={3.0,3.0}, nocancel={true,true}},
 -- Anim 70442581520184: 2 voicelines que se turnan
 {id=70442581520184, name="CHILD - Rubber Glue / Own Power", char="CHILD", mode="cycle", group="main", cooldown=0,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/c88c4eb2e6539da11170865f52c403624fad7a64/piedras%20vc%20I%20am%20rubber%20and%20you%27re%20glue..mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/78a693268fc7538dba45bfdf7783944d55b73e1b/Will%20use%20their%20own%20power%20to%20destroy%20them..mp3"},
  displayNames={"I am rubber and you're glue","Will use their own power to destroy them."},
  quotes={{t1="I am rubber and you're glue",start=0,split=0,t2=""},{t1="Will use their own power to destroy them.",start=0,split=0,t2=""}}, defaultVols={3.0,3.0}, nocancel={true,true}},
 -- Anim 123369980058846: 3 voicelines que se turnan
 {id=123369980058846, name="CHILD - Hows It / Not As Hard / I Can Fix", char="CHILD", mode="cycle", group="main", cooldown=0,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/45672931bd0ef8c76049af32305e57b120cf8b4b/How%27s%20it-.mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/b4b4e3d11631de4b8aaf9ff6a2ef7cd7ed37cf76/Not%20as%20hard%20as%20he%20made%20it%20sound..mp3","https://github.com/billierxz/Champions-rise-Vcs/blob/45d8b18167489fbcd8d35a94df33d19ef978b266/no%20wait%20I%20can%20fix.mp3"},
  displayNames={"How's it?","Not as hard as he made it sound","No, wait. I can fix..."},
  quotes={{t1="How's it?",start=0,split=0,t2=""},{t1="Not as hard as he made it sound",start=0,split=0,t2=""},{t1="No, wait. I can fix...",start=0,split=0,t2=""}}, defaultVols={3.0,3.0,3.0}, nocancel={true,true,true}},
 -- Anim/Sonido 80517026186073: EL SONIDO DEL JUEGO no es una card. La VOICELINE Dang it- SI APARECE EN LA GUI. Cuando suena el sonido del juego, suena encima esta voiceline.
 {id=80517026186073, name="CHILD - Dang It (Game Sound Overlay)", char="CHILD", mode="cycle", group="main", cooldown=0, gameSound=true,
  files={"https://github.com/billierxz/Champions-rise-Vcs/blob/6cc2e394c73d19c741b334ca5785ab2d71a6e720/dang%20it.mp3"},
  displayNames={"Dang it-"},
  quotes={{t1="Dang it-",start=0,split=0,t2=""}}, defaultVols={3.0}, nocancel={true}},
 -- PEGA AQUI ZATANNA / AGATHA
}
local EXTRA_ANIM_BY_ID = {} for _,d in ipairs(EXTRA_ANIM_DATA) do EXTRA_ANIM_BY_ID[d.id]=d end
if isfile and isfile(SAVE_FILE) then pcall(function() local dec=HttpService:JSONDecode(readfile(SAVE_FILE)) if type(dec)=="table" then VolumeData=dec if VolumeData._vfxEnabled~=nil then VfxActivos=VolumeData._vfxEnabled end if VolumeData._onlyMe~=nil then SoloMisVoces=VolumeData._onlyMe end if type(VolumeData._customQuotes)=="table" then CustomQuoteEdits=VolumeData._customQuotes
end if type(VolumeData._globeInnerHex)=="string" then local col,norm=parseHexColor(VolumeData._globeInnerHex) if col then CustomGlobeColor=col CustomGlobeHex=norm end end if type(VolumeData._globeInnerName)=="string" and VolumeData._globeInnerName~="" then CustomGlobeName=VolumeData._globeInnerName end if type(VolumeData._savedGlobeColors)=="table"
then SavedGlobeColors=VolumeData._savedGlobeColors end if type(VolumeData._burnConfig)=="table" then for k,v in pairs(VolumeData._burnConfig) do BurnConfig[k]=v end end if type(VolumeData._stepsEdits)=="table" then CustomStepsEdits=VolumeData._stepsEdits end if type(VolumeData._stepsAccum)=="table" then CustomStepsAccum=VolumeData._stepsAccum end local
_bd={count=6,appearDelay=0.2,jumpTime=0.2,holdTime=0.4,gapTime=0.2,jumpForward=0.08,pulseScale=1.35,shakeAmount=0.04,flipAmount=18,shakeTimes=3,jumpHeight=0.05} for k,v in pairs(_bd) do if BurnConfig[k]==nil then BurnConfig[k]=v end end end end) end
local function saveConfig() VolumeData._vfxEnabled=VfxActivos VolumeData._onlyMe=SoloMisVoces VolumeData._customQuotes=CustomQuoteEdits VolumeData._globeInnerHex=CustomGlobeHex VolumeData._globeInnerName=CustomGlobeName VolumeData._savedGlobeColors=SavedGlobeColors VolumeData._burnConfig=BurnConfig VolumeData._stepsEdits=CustomStepsEdits VolumeData._stepsAccum=CustomStepsAccum
if writefile then pcall(function() writefile(SAVE_FILE,HttpService:JSONEncode(VolumeData)) end) end end
local function getClipVolume(k,d) local v=VolumeData[k] if type(v)=="number" and v>0 then return v end return d or 3.0 end
local function getEffectiveQuoteSpec(a,idx) local b=(a.quotes and a.quotes[idx]) or {t1=a.displayNames[idx] or a.name,start=0,split=0,t2="",split2=0,t3="",audioDelay=0} local s=CustomQuoteEdits[tostring(a.id).."_"..tostring(idx)] if type(s)=="table" then return {t1=s.t1~=nil and tostring(s.t1) or (b.t1 or ""),start=tonumber(s.start) or tonumber(b.start)
or 0,split=tonumber(s.split) or tonumber(b.split) or 0,t2=s.t2~=nil and tostring(s.t2) or (b.t2 or ""),split2=tonumber(s.split2) or tonumber(b.split2) or 0,t3=s.t3~=nil and tostring(s.t3) or (b.t3 or ""),audioDelay=tonumber(s.audioDelay) or tonumber(b.audioDelay) or 0} end return {t1=b.t1 or "",start=tonumber(b.start) or 0,split=tonumber(b.split) or
0,t2=b.t2 or "",split2=tonumber(b.split2) or 0,t3=b.t3 or "",audioDelay=tonumber(b.audioDelay) or 0} end

-- ==================== GLOBO (V8 COMPLETO) ====================
local activeBillboards={} local activeCaptionLoops={} local charBillboards=setmetatable({},{__mode="k"})
local LOBE_SPECS={{x=0.31,y=0.35,w=0.23,h=0.32,side=-1},{x=0.45,y=0.24,w=0.28,h=0.36,side=-1},{x=0.62,y=0.23,w=0.30,h=0.38,side=1},{x=0.79,y=0.31,w=0.26,h=0.35,side=1},{x=0.83,y=0.46,w=0.24,h=0.33,side=1},{x=0.69,y=0.53,w=0.30,h=0.34,side=1},{x=0.49,y=0.54,w=0.29,h=0.34,side=-1},{x=0.34,y=0.47,w=0.24,h=0.31,side=-1}}
local DRIP_SPECS={{x=0.42,y=0.625,w=0.020,baseH=0.072,dropColor=COLOR_ROJO,side=-1},{x=0.50,y=0.645,w=0.024,baseH=0.112,dropColor=COLOR_VIOLETA,side=-1},{x=0.58,y=0.650,w=0.026,baseH=0.132,dropColor=COLOR_ROJO,side=1},{x=0.66,y=0.642,w=0.022,baseH=0.105,dropColor=COLOR_CELESTE,side=1},{x=0.74,y=0.622,w=0.019,baseH=0.068,dropColor=COLOR_ROJO,side=1}}
local function resetBubbleGeometry(cloudRoot) if not cloudRoot then return end local sg=cloudRoot:FindFirstChild("ShieldGroup") if sg then local bl=sg:FindFirstChild("BorderLayer") local sl=sg:FindFirstChild("SeparatorLayer") local il=sg:FindFirstChild("InnerLayer") for i,sp in ipairs(LOBE_SPECS) do local o=bl and bl:FindFirstChild("OuterLobe_"..i)
local s=sl and sl:FindFirstChild("SepLobe_"..i) local inn=il and il:FindFirstChild("InnerLobe_"..i) if o then o.Position=UDim2.new(sp.x,0,sp.y,0) end if s then s.Position=UDim2.new(sp.x,0,sp.y,0) end if inn then inn.Position=UDim2.new(sp.x,0,sp.y,0) end end for i,d in ipairs(DRIP_SPECS) do for _,pr in ipairs({"DripCollarOut_","DripTaperOut_","DripNeckOut_","DripCollarSep_","DripTaperSep_","DripNeckSep_","DripCollarIn_","DripTaperIn_","DripNeckIn_"})
do local f=(bl and bl:FindFirstChild(pr..i)) or (sl and sl:FindFirstChild(pr..i)) or (il and il:FindFirstChild(pr..i)) if f then f.Position=UDim2.new(d.x,0,d.y,0) end end local bo=bl and bl:FindFirstChild("DripBulbOut_"..i) local bs=sl and sl:FindFirstChild("DripBulbSep_"..i) local bi=il and il:FindFirstChild("DripBulbIn_"..i) if bo then bo.Position=UDim2.new(d.x,0,d.y+d.baseH,0)
end if bs then bs.Position=UDim2.new(d.x,0,d.y+d.baseH,0) end if bi then bi.Position=UDim2.new(d.x,0,d.y+d.baseH,0) end end local cc=il and il:FindFirstChild("CenterCore") if cc then cc.Position=UDim2.new(0.57,0,0.39,0) cc.Size=UDim2.new(0.50,0,0.32,0) cc.BackgroundTransparency=0 end end local hs=cloudRoot:FindFirstChild("HeaderSignature") if hs then
hs.Position=UDim2.new(0.54,0,0.145,0) hs.Rotation=-3 local ub=hs:FindFirstChild("UnderlineBeam") if ub then ub.Position=BEAM_POS ub.Size=BEAM_SIZE ub.ScaleType=Enum.ScaleType.Stretch end end local stz=cloudRoot:FindFirstChild("SafeTextZone") local qb=stz and stz:FindFirstChild("QuoteBox") local ql=qb and qb:FindFirstChild("QuoteLbl") if ql then ql.Rotation=0
end local br=cloudRoot:FindFirstChild("EnergyBreachLayer") if br then br.Visible=false for _,ch in ipairs(br:GetChildren()) do if ch.Name=="DynamicPlasmaDrop" then ch:Destroy() end end end end
local function refreshAllBillboardInnerColors() for _,bb in pairs(charBillboards) do if bb and bb.Parent then local cr=bb:FindFirstChild("CloudRoot") local sg=cr and cr:FindFirstChild("ShieldGroup") local il=sg and sg:FindFirstChild("InnerLayer") applyInnerColorToLayer(il) end end end
local function setHeadParticles(char,enabled,isSad) if not char then return end local head=char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart") if not head then return end local att=head:FindFirstChild("OmegaVoiceVFXAttachment") if not enabled
or not VfxActivos then if att then for _,p in ipairs(att:GetChildren()) do if p:IsA("ParticleEmitter") then p.Enabled=false end end end return end if not att then att=Instance.new("Attachment") att.Name="OmegaVoiceVFXAttachment" att.Position=Vector3.new(0.45,0.55,0) att.Parent=head local sp=Instance.new("ParticleEmitter") sp.Name="VoiceSparks" sp.Texture="rbxassetid://243098098"
sp.Rate=16 sp.Lifetime=NumberRange.new(0.55,1.0) sp.Speed=NumberRange.new(1.1,2.4) sp.SpreadAngle=Vector2.new(360,360) sp.LightEmission=1 sp.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0.14),NumberSequenceKeypoint.new(0.6,0.22),NumberSequenceKeypoint.new(1,0)}) sp.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.15),NumberSequenceKeypoint.new(0.8,0.4),NumberSequenceKeypoint.new(1,1)})
sp.Parent=att local gl=Instance.new("ParticleEmitter") gl.Name="VoiceGlow" gl.Texture="rbxassetid://243098098" gl.Rate=6 gl.Lifetime=NumberRange.new(0.65,0.95) gl.Speed=NumberRange.new(0.2,0.5) gl.SpreadAngle=Vector2.new(180,180) gl.LightEmission=0.85 gl.Size=NumberSequence.new({NumberSequenceKeypoint.new(0,0.65),NumberSequenceKeypoint.new(0.5,1.1),NumberSequenceKeypoint.new(1,1.35)})
gl.Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.70),NumberSequenceKeypoint.new(0.5,0.82),NumberSequenceKeypoint.new(1,1)}) gl.Parent=att end local cs=isSad and ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(115,185,255)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(130,115,205)),ColorSequenceKeypoint.new(1,Color3.fromRGB(80,130,200))})
or ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.5,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_VIOLETA)}) for _,p in ipairs(att:GetChildren()) do if p:IsA("ParticleEmitter") then p.Color=cs p.Enabled=true end end end

local function getBillboard(char)
 if not char then return nil end local head=char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Torso") or char.PrimaryPart or char:FindFirstChildWhichIsA("BasePart") if not head then return nil end
 local ex=charBillboards[char] if ex and ex.Parent then ex.Adornee=head ex.MaxDistance=math.huge local cr=ex:FindFirstChild("CloudRoot") local sg=cr and cr:FindFirstChild("ShieldGroup") local il=sg and sg:FindFirstChild("InnerLayer") applyInnerColorToLayer(il) return ex end
 local pg=player:WaitForChild("PlayerGui") local name="ChampionsRiseForceShieldBB_"..char.Name local old=pg:FindFirstChild(name) if old then old:Destroy() end
 local bb=Instance.new("BillboardGui") bb.Name=name bb.Adornee=head bb.Size=UDim2.new(4.15,0,2.75,0) bb.StudsOffset=Vector3.new(2.55,2.15,0) bb.AlwaysOnTop=false bb.LightInfluence=0 bb.MaxDistance=math.huge bb.ClipsDescendants=false bb.ResetOnSpawn=false bb.Enabled=false bb.Parent=pg charBillboards[char]=bb
 local cloudRoot=Instance.new("Frame") cloudRoot.Name="CloudRoot" cloudRoot.AnchorPoint=Vector2.new(0.5,0.5) cloudRoot.Position=UDim2.new(0.5,0,0.5,0) cloudRoot.Size=UDim2.new(1,0,1,0) cloudRoot.Rotation=-3 cloudRoot.BackgroundTransparency=1 cloudRoot.ClipsDescendants=false cloudRoot.Visible=false cloudRoot.Parent=bb
 local holder=Instance.new("Frame") holder.Name="HalftoneHolder" holder.Size=UDim2.new(1,0,1,0) holder.BackgroundTransparency=1 holder.ZIndex=1 holder.Parent=cloudRoot
 for row=0,14 do for col=0,19 do local st=(row%2==0) and 0.020 or 0 local px=0.05+(col/19)*0.90+st local py=0.01+(row/14)*0.82 local md=999 for _,sp in ipairs(LOBE_SPECS) do local dx=(px-sp.x)/(sp.w*0.52) local dy=(py-sp.y)/(sp.h*0.52) local d=math.sqrt(dx*dx+dy*dy) if d<md then md=d end end if md>=1.02 and md<=1.50 then local dot=Instance.new("Frame")
dot.AnchorPoint=Vector2.new(0.5,0.5) dot.Position=UDim2.new(px,0,py,0) local te=1-((md-1.02)/0.48) local sz=math.clamp(0.007+te*0.011,0.007,0.018) dot.Size=UDim2.new(sz,0,sz*1.55,0) dot.BackgroundColor3=GLOBAL_PALETTE[((row+col)%3)+1] dot.BackgroundTransparency=math.clamp(0.80-te*0.44,0.28,0.84) dot.BorderSizePixel=0 dot.ZIndex=1 dot.Parent=holder Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0)
end end end
 local sg=Instance.new("CanvasGroup") sg.Name="ShieldGroup" sg.Size=UDim2.new(1,0,1,0) sg.BackgroundTransparency=1 sg.GroupTransparency=0.24 sg.ZIndex=2 sg.Parent=cloudRoot
 local bl=Instance.new("CanvasGroup") bl.Name="BorderLayer" bl.Size=UDim2.new(1,0,1,0) bl.BackgroundTransparency=1 bl.ZIndex=2 bl.Parent=sg
 local bg=Instance.new("UIGradient",bl) bg.Name="BorderGrad" bg.Rotation=18 bg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.28,COLOR_ROJO),ColorSequenceKeypoint.new(0.50,COLOR_VIOLETA),ColorSequenceKeypoint.new(0.72,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_CELESTE)})
 local sl=Instance.new("CanvasGroup") sl.Name="SeparatorLayer" sl.Size=UDim2.new(1,0,1,0) sl.BackgroundTransparency=1 sl.ZIndex=3 sl.Parent=sg
 local il=Instance.new("CanvasGroup") il.Name="InnerLayer" il.Size=UDim2.new(1,0,1,0) il.BackgroundTransparency=1 il.ZIndex=4 il.Parent=sg
 local ig=Instance.new("UIGradient",il) ig.Name="InnerGrad" ig.Rotation=30 ig.Color=getDefaultInnerColorSequence()
 for i,sp in ipairs(LOBE_SPECS) do local o=Instance.new("Frame") o.Name="OuterLobe_"..i o.AnchorPoint=Vector2.new(0.5,0.5) o.Position=UDim2.new(sp.x,0,sp.y,0) o.Size=UDim2.new(sp.w+0.032,0,sp.h+0.048,0) o.BackgroundColor3=Color3.fromRGB(255,255,255) o.BorderSizePixel=0 o.Parent=bl Instance.new("UICorner",o).CornerRadius=UDim.new(1,0) local s=Instance.new("Frame")
s.Name="SepLobe_"..i s.AnchorPoint=Vector2.new(0.5,0.5) s.Position=UDim2.new(sp.x,0,sp.y,0) s.Size=UDim2.new(sp.w+0.010,0,sp.h+0.015,0) s.BackgroundColor3=SHIELD_SEPARATOR s.BorderSizePixel=0 s.Parent=sl Instance.new("UICorner",s).CornerRadius=UDim.new(1,0) local inn=Instance.new("Frame") inn.Name="InnerLobe_"..i inn.AnchorPoint=Vector2.new(0.5,0.5)
inn.Position=UDim2.new(sp.x,0,sp.y,0) inn.Size=UDim2.new(sp.w,0,sp.h,0) inn.BackgroundColor3=Color3.fromRGB(255,255,255) inn.BorderSizePixel=0 inn.Parent=il Instance.new("UICorner",inn).CornerRadius=UDim.new(1,0) end
 local cc=Instance.new("Frame") cc.Name="CenterCore" cc.AnchorPoint=Vector2.new(0.5,0.5) cc.Position=UDim2.new(0.57,0,0.39,0) cc.Size=UDim2.new(0.50,0,0.32,0) cc.BackgroundColor3=Color3.fromRGB(255,255,255) cc.BorderSizePixel=0 cc.Parent=il Instance.new("UICorner",cc).CornerRadius=UDim.new(0.45,0)
 local dripLayer=Instance.new("Frame") dripLayer.Name="DripEffectsLayer" dripLayer.Size=UDim2.new(1,0,1,0) dripLayer.BackgroundTransparency=1 dripLayer.ZIndex=5 dripLayer.Parent=cloudRoot
 for i,d in ipairs(DRIP_SPECS) do
  local function mk(layer,nm,sz,col,anchorY) local f=Instance.new("Frame") f.Name=nm..i f.AnchorPoint=Vector2.new(0.5,anchorY or 0.5) f.Position=UDim2.new(d.x,0,d.y,0) f.Size=sz f.BackgroundColor3=col f.BorderSizePixel=0 f.Parent=layer Instance.new("UICorner",f).CornerRadius=UDim.new(1,0) return f end
  mk(bl,"DripCollarOut_",UDim2.new(d.w*2.85+0.026,0,0.066,0),Color3.fromRGB(255,255,255)) mk(bl,"DripTaperOut_",UDim2.new(d.w*1.80+0.026,0,d.baseH*0.45+0.024,0),Color3.fromRGB(255,255,255),0) mk(bl,"DripNeckOut_",UDim2.new(d.w*0.85+0.024,0,d.baseH+0.024,0),Color3.fromRGB(255,255,255),0) local bo=mk(bl,"DripBulbOut_",UDim2.new(d.w*1.65+0.026,0,(d.w*1.65)*1.72+0.038,0),Color3.fromRGB(255,255,255))
bo.Position=UDim2.new(d.x,0,d.y+d.baseH,0)
  mk(sl,"DripCollarSep_",UDim2.new(d.w*2.85+0.010,0,0.044,0),SHIELD_SEPARATOR) mk(sl,"DripTaperSep_",UDim2.new(d.w*1.80+0.010,0,d.baseH*0.45+0.010,0),SHIELD_SEPARATOR,0) mk(sl,"DripNeckSep_",UDim2.new(d.w*0.85+0.008,0,d.baseH+0.010,0),SHIELD_SEPARATOR,0) local bs=mk(sl,"DripBulbSep_",UDim2.new(d.w*1.65+0.010,0,(d.w*1.65)*1.72+0.014,0),SHIELD_SEPARATOR)
bs.Position=UDim2.new(d.x,0,d.y+d.baseH,0)
  mk(il,"DripCollarIn_",UDim2.new(d.w*2.85,0,0.032,0),Color3.fromRGB(255,255,255)) mk(il,"DripTaperIn_",UDim2.new(d.w*1.80,0,d.baseH*0.45,0),Color3.fromRGB(255,255,255),0) mk(il,"DripNeckIn_",UDim2.new(d.w*0.85,0,d.baseH,0),Color3.fromRGB(255,255,255),0) local bi=mk(il,"DripBulbIn_",UDim2.new(d.w*1.65,0,(d.w*1.65)*1.72,0),Color3.fromRGB(255,255,255))
bi.Position=UDim2.new(d.x,0,d.y+d.baseH,0)
  local gl=Instance.new("Frame") gl.Name="DripGloss_"..i gl.AnchorPoint=Vector2.new(0.5,0.5) gl.Position=UDim2.new(d.x-d.w*0.35,0,d.y+d.baseH-0.004,0) gl.Size=UDim2.new(d.w*0.42,0,d.w*0.85,0) gl.BackgroundColor3=COLOR_CELESTE gl.BackgroundTransparency=0.25 gl.BorderSizePixel=0 gl.Parent=dripLayer Instance.new("UICorner",gl).CornerRadius=UDim.new(1,0)
 end
 for i,tc in ipairs({{x=0.24,y=0.68,w=0.068,h=0.104},{x=0.14,y=0.78,w=0.046,h=0.070},{x=0.06,y=0.87,w=0.028,h=0.043}}) do local function orb(layer,nm,sz,col) local f=Instance.new("Frame") f.Name=nm..i f.AnchorPoint=Vector2.new(0.5,0.5) f.Position=UDim2.new(tc.x,0,tc.y,0) f.Size=sz f.BackgroundColor3=col f.BorderSizePixel=0 f.Parent=layer Instance.new("UICorner",f).CornerRadius=UDim.new(1,0)
end orb(bl,"OrbOuter_",UDim2.new(tc.w+0.022,0,tc.h+0.034,0),Color3.fromRGB(255,255,255)) orb(sl,"OrbSep_",UDim2.new(tc.w+0.008,0,tc.h+0.012,0),SHIELD_SEPARATOR) orb(il,"OrbInner_",UDim2.new(tc.w,0,tc.h,0),Color3.fromRGB(255,255,255)) end
 local hs=Instance.new("Frame") hs.Name="HeaderSignature" hs.AnchorPoint=Vector2.new(0.5,0.5) hs.Position=UDim2.new(0.54,0,0.145,0) hs.Size=UDim2.new(0.62,0,0.165,0) hs.Rotation=-3 hs.BackgroundTransparency=1 hs.ClipsDescendants=false hs.ZIndex=14 hs.Parent=cloudRoot
 local star=Instance.new("ImageLabel") star.Name="StarEmblem" star.AnchorPoint=Vector2.new(0.5,0.5) star.Position=UDim2.new(0.115,0,0.43,0) star.Size=UDim2.new(0.325,0,1.76,0) star.BackgroundTransparency=1 star.BorderSizePixel=0 star.Image="" star.ScaleType=Enum.ScaleType.Fit star.ZIndex=17 star.Parent=hs applySafeWebImage(star,STAR_EMBLEM_URL,"omega_spidey_star_v2.png")
 local ntg=Instance.new("Frame") ntg.Name="NameTextGroup" ntg.AnchorPoint=Vector2.new(0,0.5) ntg.Position=UDim2.new(0.295,0,0.36,0) ntg.Size=UDim2.new(0.685,0,0.68,0) ntg.BackgroundTransparency=1 ntg.ZIndex=15 ntg.Parent=hs
 for _,cfg in ipairs({{"ShadowCyan",UDim2.new(-0.016,0,-0.022,0),COLOR_CELESTE},{"ShadowRed",UDim2.new(0.016,0,0.022,0),COLOR_ROJO}}) do local t=Instance.new("TextLabel") t.Name=cfg[1] t.Position=cfg[2] t.Size=UDim2.new(1,0,1,0) t.BackgroundTransparency=1 t.Font=Enum.Font.Bangers t.TextScaled=true t.TextXAlignment=Enum.TextXAlignment.Left t.TextColor3=cfg[3]
t.TextTransparency=0.22 t.Text="CHILD" t.ZIndex=15 t.Parent=ntg end
 local hl=Instance.new("TextLabel") hl.Name="HeaderLbl" hl.Size=UDim2.new(1,0,1,0) hl.BackgroundTransparency=1 hl.Font=Enum.Font.Bangers hl.TextScaled=true hl.TextXAlignment=Enum.TextXAlignment.Left hl.TextColor3=Color3.fromRGB(255,255,255) hl.Text="CHILD" hl.ZIndex=16 hl.Parent=ntg
 local hg=Instance.new("UIGradient",hl) hg.Name="HeaderGrad" hg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(0.45,COLOR_CELESTE),ColorSequenceKeypoint.new(0.75,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(1,COLOR_VIOLETA)}) local hst=Instance.new("UIStroke",hl) hst.Color=Color3.fromRGB(10,20,46)
hst.Thickness=2.2
 local beam=Instance.new("ImageLabel") beam.Name="UnderlineBeam" beam.AnchorPoint=Vector2.new(0.5,0.5) beam.Position=BEAM_POS beam.Size=BEAM_SIZE beam.BackgroundTransparency=1 beam.BorderSizePixel=0 beam.Image="" beam.ScaleType=Enum.ScaleType.Stretch beam.ZIndex=16 beam.Parent=hs applySafeWebImage(beam,ENERGY_BEAM_URL,"omega_spidey_beam_v3.png")
 applyInnerColorToLayer(il)
 local br=Instance.new("Frame") br.Name="EnergyBreachLayer" br.Size=UDim2.new(1,0,1,0) br.BackgroundTransparency=1 br.Visible=false br.ZIndex=12 br.Parent=cloudRoot
 local bo=Instance.new("Frame") bo.Name="BreachOrigin" bo.AnchorPoint=Vector2.new(0.5,0.5) bo.Position=UDim2.new(0.55,0,0.195,0) bo.Size=UDim2.new(0,0,0,0) bo.BackgroundColor3=Color3.fromRGB(225,250,255) bo.BackgroundTransparency=1 bo.BorderSizePixel=0 bo.ZIndex=13 bo.Parent=br Instance.new("UICorner",bo).CornerRadius=UDim.new(1,0)
 local oring=Instance.new("Frame") oring.Name="OriginRing" oring.AnchorPoint=Vector2.new(0.5,0.5) oring.Position=UDim2.new(0.55,0,0.195,0) oring.Size=UDim2.new(0,0,0,0) oring.BackgroundTransparency=1 oring.ZIndex=13 oring.Parent=br Instance.new("UICorner",oring).CornerRadius=UDim.new(1,0) local ors=Instance.new("UIStroke",oring) ors.Name="OriginRingStroke"
ors.Color=COLOR_CELESTE ors.Thickness=2 ors.Transparency=1
 local stz=Instance.new("Frame") stz.Name="SafeTextZone" stz.AnchorPoint=Vector2.new(0.5,0.5) stz.Position=UDim2.new(0.57,0,0.415,0) stz.Size=UDim2.new(0.55,0,0.33,0) stz.ClipsDescendants=true stz.BackgroundTransparency=1 stz.ZIndex=9 stz.Parent=cloudRoot
 local qb=Instance.new("Frame") qb.Name="QuoteBox" qb.Size=UDim2.new(1,0,1,0) qb.ClipsDescendants=true qb.BackgroundTransparency=1 qb.ZIndex=9 qb.Parent=stz
 local ql=Instance.new("TextLabel") ql.Name="QuoteLbl" ql.Size=UDim2.new(1,0,1,0) ql.BackgroundTransparency=1 ql.Font=Enum.Font.Bangers ql.TextWrapped=true ql.TextScaled=true ql.TextColor3=Color3.fromRGB(255,255,255) ql.Text="" ql.ZIndex=10 ql.Parent=qb
 local qs=Instance.new("UIStroke",ql) qs.Name="QuoteStroke" qs.Color=Color3.fromRGB(12,26,54) qs.Thickness=2 local tg=Instance.new("UIGradient",ql) tg.Name="TextLightGrad" tg.Rotation=12 tg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.32,COLOR_ROJO),ColorSequenceKeypoint.new(0.50,COLOR_VIOLETA),ColorSequenceKeypoint.new(0.68,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_CELESTE)})
 return bb
end
local function spawnPlasmaLeakDrop(parentLayer,ox,oy) if not parentLayer or not parentLayer.Parent then return end local drop=Instance.new("Frame") drop.Name="DynamicPlasmaDrop" drop.AnchorPoint=Vector2.new(0.5,0.5) drop.Position=UDim2.new(ox,0,oy,0) drop.Size=UDim2.new(0.015,0,0.024,0) drop.BackgroundColor3=({COLOR_CELESTE,COLOR_VIOLETA,Color3.fromRGB(210,245,255)})[math.random(1,3)]
drop.BackgroundTransparency=0.1 drop.BorderSizePixel=0 drop.ZIndex=13 drop.Parent=parentLayer Instance.new("UICorner",drop).CornerRadius=UDim.new(1,0) local ds=Instance.new("UIStroke",drop) ds.Color=SHIELD_SEPARATOR ds.Thickness=1 local drift=(math.random()-0.5)*0.12 local fallY=math.min(oy+0.18+math.random()*0.16,0.97) local dur=0.65+math.random()*0.30
local tw=TweenService:Create(drop,TweenInfo.new(dur,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(math.clamp(ox+drift,0.05,0.95),0,fallY,0),Size=UDim2.new(0.008,0,0.036,0),BackgroundTransparency=1}) TweenService:Create(ds,TweenInfo.new(dur,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Transparency=1}):Play() tw:Play() tw.Completed:Connect(function()
if drop then drop:Destroy() end end) end
local function startProgressiveEnergyBreach(cloudRoot,sessionId,char) if not cloudRoot then return end local bl=cloudRoot:FindFirstChild("EnergyBreachLayer") if not bl then return end bl.Visible=true local bo=bl:FindFirstChild("BreachOrigin") local oring=bl:FindFirstChild("OriginRing") local ors=oring and oring:FindFirstChild("OriginRingStroke") if
bo then bo.Size=UDim2.new(0,0,0,0) bo.BackgroundTransparency=1 end if oring then oring.Size=UDim2.new(0,0,0,0) if ors then ors.Transparency=1 end end task.delay(0.24,function() if not bl or not bl.Parent then return end if char and char:GetAttribute("VoiceSession")~=sessionId then return end if bo then bo.BackgroundTransparency=0.05 TweenService:Create(bo,TweenInfo.new(0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(0.032,0,0.048,0)}):Play()
end if oring and ors then ors.Transparency=0.1 TweenService:Create(oring,TweenInfo.new(0.45,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(0.18,0,0.26,0)}):Play() TweenService:Create(ors,TweenInfo.new(0.45,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Transparency=1}):Play() end end) for step=1,5 do task.delay(0.45+(step-1)*0.10,function()
if bl and bl.Parent and (not char or char:GetAttribute("VoiceSession")==sessionId) then spawnPlasmaLeakDrop(bl,0.548+(math.random()-0.5)*0.02,0.20+(step-1)*0.075) end end) end end

-- BURN V16: salta hacia ADELANTE palpitando + SHAKE lados + VOLTEO. Globo NO se mueve, solo letras.
local function startBurnBounce(char, sessionId)
 task.spawn(function()
  local total = tonumber(BurnConfig.count) or 6
  for b=1, total do
   if not char or char:GetAttribute("VoiceSession")~=sessionId then return end
   local bb=charBillboards[char] if not bb or not bb.Parent then return end local cr=bb:FindFirstChild("CloudRoot") if not cr then return end
   local stz=cr:FindFirstChild("SafeTextZone") local qb=stz and stz:FindFirstChild("QuoteBox") local ql=qb and qb:FindFirstChild("QuoteLbl")
   if ql then ql.Text="" end
   local letters={} local word="Burn"
   for li=1,#word do
    local lt=Instance.new("TextLabel") lt.Name="BurnLetter_"..li lt.AnchorPoint=Vector2.new(0.5,0.5)
    lt.Position=UDim2.new(0.32+(li-1)*0.12,0,0.5,0) lt.Size=UDim2.new(0.14,0,0.9,0)
    lt.BackgroundTransparency=1 lt.Font=Enum.Font.Bangers lt.TextScaled=true lt.Text=word:sub(li,li)
    lt.TextColor3=Color3.fromRGB(255,255,255) lt.ZIndex=11 lt.Parent=qb
    local st=Instance.new("UIStroke",lt) st.Color=Color3.fromRGB(12,26,54) st.Thickness=2
    local gr=Instance.new("UIGradient",lt) gr.Rotation=12 gr.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.5,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_VIOLETA)})
    table.insert(letters, lt)
   end
   task.wait(round1(BurnConfig.appearDelay))
   local jt=round1(BurnConfig.jumpTime) local pulse=tonumber(BurnConfig.pulseScale) or 1.35 local fwd=tonumber(BurnConfig.jumpForward) or 0.08 local jh=tonumber(BurnConfig.jumpHeight) or 0.05 local flip=tonumber(BurnConfig.flipAmount) or 18 local shake=tonumber(BurnConfig.shakeAmount) or 0.04 local shakeN=tonumber(BurnConfig.shakeTimes) or 3
   for li, lt in ipairs(letters) do
    if not char or char:GetAttribute("VoiceSession")~=sessionId then break end
    local baseX=0.32+(li-1)*0.12 local dir=(li%2==1) and 1 or -1
    TweenService:Create(lt, TweenInfo.new(jt, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position=UDim2.new(baseX+fwd,0,0.5-jh,0), Size=UDim2.new(0.14*pulse,0,0.9*pulse,0), Rotation=flip*dir}):Play() task.wait(jt)
    TweenService:Create(lt, TweenInfo.new(jt, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position=UDim2.new(baseX+fwd,0,0.5,0), Size=UDim2.new(0.14,0,0.9,0), Rotation=0}):Play() task.wait(jt)
   end
   for sh=1, shakeN do
    for _, lt in ipairs(letters) do TweenService:Create(lt, TweenInfo.new(0.06, Enum.EasingStyle.Linear), {Position=UDim2.new(lt.Position.X.Scale-shake,0,lt.Position.Y.Scale,0), Rotation=-flip*0.5}):Play() end task.wait(0.06)
    for _, lt in ipairs(letters) do TweenService:Create(lt, TweenInfo.new(0.06, Enum.EasingStyle.Linear), {Position=UDim2.new(lt.Position.X.Scale+shake*2,0,lt.Position.Y.Scale,0), Rotation=flip*0.5}):Play() end task.wait(0.06)
    for _, lt in ipairs(letters) do TweenService:Create(lt, TweenInfo.new(0.06, Enum.EasingStyle.Linear), {Position=UDim2.new(lt.Position.X.Scale-shake,0,lt.Position.Y.Scale,0), Rotation=0}):Play() end task.wait(0.06)
   end
   task.wait(round1(BurnConfig.holdTime))
   for _, lt in ipairs(letters) do if lt then lt:Destroy() end end
   if ql then ql.Text="" end
   task.wait(round1(BurnConfig.gapTime))
  end
 end)
end

local function startCaptionEffectsLoop(char,sessionId,vfxType,isSong,isSadDeath)
 activeCaptionLoops[char]=sessionId local startTime=tick() local nextDrop=0 local nextLeak=0.85
 task.spawn(function() while activeCaptionLoops[char]==sessionId and char and char.Parent do local bb=charBillboards[char] if not bb or not bb.Parent or not bb.Enabled then break end local cr=bb:FindFirstChild("CloudRoot") if not cr or not cr.Visible then break end local elapsed=tick()-startTime
  local hs=cr:FindFirstChild("HeaderSignature") local star=hs and hs:FindFirstChild("StarEmblem") local ntg=hs and hs:FindFirstChild("NameTextGroup") local sc=ntg and ntg:FindFirstChild("ShadowCyan") local sr=ntg and ntg:FindFirstChild("ShadowRed") local hl=ntg and ntg:FindFirstChild("HeaderLbl") local hg=hl and hl:FindFirstChild("HeaderGrad")
  if star then star.Rotation=(elapsed*32)%360 local p=1+math.sin(elapsed*3.4)*0.07 star.Size=UDim2.new(0.325*p,0,1.76*p,0) end if sc and sr then local g=math.sin(elapsed*3.8)*0.005 sc.Position=UDim2.new(-0.016-g,0,-0.022,0) sr.Position=UDim2.new(0.016+g,0,0.022,0) end if hg then hg.Offset=Vector2.new(math.sin(elapsed*2.1)*0.70,0) end
  local stz=cr:FindFirstChild("SafeTextZone") local qb=stz and stz:FindFirstChild("QuoteBox") local ql=qb and qb:FindFirstChild("QuoteLbl") local tg=ql and ql:FindFirstChild("TextLightGrad") if tg then tg.Offset=Vector2.new(math.sin(elapsed*(isSadDeath and 1.1 or 2.5))*0.85,0) end
  local sg=cr:FindFirstChild("ShieldGroup") local dripLayer=cr:FindFirstChild("DripEffectsLayer") local split=0 if isSadDeath and elapsed>0.45 then local rt=math.clamp((elapsed-0.45)/0.85,0,1) split=rt*rt*(3-2*rt) end
  if sg then sg.GroupTransparency=math.clamp((isSadDeath and 0.26 or 0.22)+math.sin(elapsed*2.8)*0.04,0.15,0.45) local bl2=sg:FindFirstChild("BorderLayer") local sl=sg:FindFirstChild("SeparatorLayer") local il=sg:FindFirstChild("InnerLayer") if isSadDeath then for i,sp in ipairs(LOBE_SPECS) do local dx=(sp.side==-1) and (-0.052*split) or (0.066*split)
local dy=(sp.side==-1) and (0.012*split) or (0.062*split) local o=bl2 and bl2:FindFirstChild("OuterLobe_"..i) local s=sl and sl:FindFirstChild("SepLobe_"..i) local inn=il and il:FindFirstChild("InnerLobe_"..i) if o then o.Position=UDim2.new(sp.x+dx,0,sp.y+dy,0) end if s then s.Position=UDim2.new(sp.x+dx,0,sp.y+dy,0) end if inn then inn.Position=UDim2.new(sp.x+dx,0,sp.y+dy,0)
end end local cc=il and il:FindFirstChild("CenterCore") if cc then cc.Size=UDim2.new(0.50*(1-split*0.76),0,0.32*(1-split*0.28),0) cc.Position=UDim2.new(0.57,0,0.39+0.03*split,0) cc.BackgroundTransparency=split*0.65 end if hs then hs.Position=UDim2.new(0.54-0.030*split,0,0.145+0.012*split,0) hs.Rotation=-3-5.0*split+math.sin(elapsed*2.2)*0.7 end if ql
then ql.Rotation=3.0*split end local brl=cr:FindFirstChild("EnergyBreachLayer") if brl and elapsed>0.55 and elapsed>=nextLeak then nextLeak=elapsed+0.34 spawnPlasmaLeakDrop(brl,0.548+(math.random()-0.5)*0.02,0.22+math.random()*0.34) end end local bgg=bl2 and bl2:FindFirstChild("BorderGrad") local igg=il and il:FindFirstChild("InnerGrad") if bgg then
bgg.Offset=Vector2.new(math.sin(elapsed*(isSadDeath and 0.9 or 2.2))*0.88,0) bgg.Rotation=18+math.cos(elapsed*1.4)*28 end if igg and igg.Enabled then igg.Offset=Vector2.new(math.cos(elapsed*1.6)*0.45,0) igg.Rotation=(elapsed*25)%360 end
   for i,d in ipairs(DRIP_SPECS) do local wave=(math.sin(elapsed*(2.1+i*0.35)*(isSadDeath and 0.65 or 1.0)+i*1.5)+1)*0.5 local curH=d.baseH+wave*(isSadDeath and 0.125 or 0.082) local bs=0.92+wave*0.32 local nt=1.0-wave*0.25 local dOffX=isSadDeath and ((d.side==-1) and (-0.048*split) or (0.062*split)) or 0 local dOffY=isSadDeath and ((d.side==-1) and
(0.012*split) or (0.060*split)) or 0 local dxp=d.x+dOffX local dyp=d.y+dOffY local function upd(layer,prefix,sz) local f=layer and layer:FindFirstChild(prefix..i) if f then f.Position=UDim2.new(dxp,0,dyp,0) if sz then f.Size=sz end end end upd(bl2,"DripCollarOut_") upd(bl2,"DripTaperOut_",UDim2.new(d.w*1.80+0.026,0,curH*0.45+0.024,0)) upd(bl2,"DripNeckOut_",UDim2.new((d.w*0.85*nt)+0.024,0,curH+0.024,0))
local bO=bl2 and bl2:FindFirstChild("DripBulbOut_"..i) if bO then bO.Position=UDim2.new(dxp,0,dyp+curH,0) bO.Size=UDim2.new((d.w*1.65)*bs+0.026,0,((d.w*1.65)*1.72)*bs+0.038,0) end upd(sl,"DripCollarSep_") upd(sl,"DripTaperSep_",UDim2.new(d.w*1.80+0.010,0,curH*0.45+0.010,0)) upd(sl,"DripNeckSep_",UDim2.new((d.w*0.85*nt)+0.008,0,curH+0.010,0)) local bS=sl
and sl:FindFirstChild("DripBulbSep_"..i) if bS then bS.Position=UDim2.new(dxp,0,dyp+curH,0) bS.Size=UDim2.new((d.w*1.65)*bs+0.010,0,((d.w*1.65)*1.72)*bs+0.014,0) end upd(il,"DripCollarIn_") upd(il,"DripTaperIn_",UDim2.new(d.w*1.80,0,curH*0.45,0)) upd(il,"DripNeckIn_",UDim2.new(d.w*0.85*nt,0,curH,0)) local bI=il and il:FindFirstChild("DripBulbIn_"..i)
if bI then bI.Position=UDim2.new(dxp,0,dyp+curH,0) bI.Size=UDim2.new((d.w*1.65)*bs,0,((d.w*1.65)*1.72)*bs,0) end local gl=dripLayer and dripLayer:FindFirstChild("DripGloss_"..i) if gl then gl.Position=UDim2.new(dxp-(d.w*0.35*bs),0,dyp+curH-0.004,0) gl.Size=UDim2.new(d.w*0.42*bs,0,d.w*0.85*bs,0) end end
   if dripLayer and tick()>=nextDrop then nextDrop=tick()+(isSadDeath and 0.32 or 0.48) local pick=math.random(1,#DRIP_SPECS) local d=DRIP_SPECS[pick] local bI=il and il:FindFirstChild("DripBulbIn_"..pick) if bI then local drop=Instance.new("Frame") drop.AnchorPoint=Vector2.new(0.5,0.5) drop.Position=bI.Position drop.Size=UDim2.new(0.020,0,0.036,0)
drop.BackgroundColor3=isSadDeath and COLOR_CELESTE or d.dropColor drop.BorderSizePixel=0 drop.Parent=dripLayer Instance.new("UICorner",drop).CornerRadius=UDim.new(1,0) local ds=Instance.new("UIStroke",drop) ds.Color=SHIELD_SEPARATOR ds.Thickness=1.2 local ft=TweenService:Create(drop,TweenInfo.new(0.58,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Position=UDim2.new(bI.Position.X.Scale,0,math.min(bI.Position.Y.Scale+0.22,0.98),0),Size=UDim2.new(0.011,0,0.048,0),BackgroundTransparency=1})
TweenService:Create(ds,TweenInfo.new(0.58,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Transparency=1}):Play() ft:Play() ft.Completed:Connect(function() if drop then drop:Destroy() end end) end end
   for i=1,3 do local base={{w=0.068,h=0.104},{w=0.046,h=0.070},{w=0.028,h=0.043}} local pulse=1+math.sin(elapsed*4.2-i*0.7)*0.12 local oo=bl2 and bl2:FindFirstChild("OrbOuter_"..i) local os=sl and sl:FindFirstChild("OrbSep_"..i) local oi=il and il:FindFirstChild("OrbInner_"..i) if oo then oo.Size=UDim2.new((base[i].w+0.022)*pulse,0,(base[i].h+0.034)*pulse,0)
end if os then os.Size=UDim2.new((base[i].w+0.008)*pulse,0,(base[i].h+0.012)*pulse,0) end if oi then oi.Size=UDim2.new(base[i].w*pulse,0,base[i].h*pulse,0) end end end
  local panX=math.sin(elapsed*(isSadDeath and 1.2 or 2.1))*0.022 local panY=math.cos(elapsed*(isSadDeath and 1.4 or 2.7))*0.016+(isSadDeath and 0.050*split or 0) local shX,shY,shR=0,0,0 if vfxType=="damage" and elapsed<0.35 then local p=1-(elapsed/0.35) shX=math.sin(elapsed*62)*0.018*p shY=math.cos(elapsed*68)*0.014*p shR=math.sin(elapsed*54)*2.8*p
elseif isSadDeath and elapsed>=0.24 and elapsed<1.15 then local pt=elapsed-0.24 local env=math.sin(math.clamp(pt/0.91,0,1)*math.pi) shX=math.sin(elapsed*64)*0.024*env shY=math.cos(elapsed*70)*0.018*env shR=math.sin(elapsed*56)*3.8*env end cr.Position=UDim2.new(0.5+panX+shX,0,0.5+panY+shY,0) cr.Rotation=(isSadDeath and (-3+9.5*split) or -3)+math.sin(elapsed*1.9)*1.6+shR
RunService.RenderStepped:Wait() end end)
end
local function transitionBubbleQuote(char,sessionId,newText) if not char or not newText then return end local bb=charBillboards[char] if not bb or not bb.Parent then return end local cr=bb:FindFirstChild("CloudRoot") local stz=cr and cr:FindFirstChild("SafeTextZone") local qb=stz and stz:FindFirstChild("QuoteBox") local ql=qb and qb:FindFirstChild("QuoteLbl")
if not ql then return end local qs=ql:FindFirstChild("QuoteStroke") or ql:FindFirstChildOfClass("UIStroke") task.spawn(function() if char:GetAttribute("VoiceSession")~=sessionId then return end local fo=TweenService:Create(ql,TweenInfo.new(0.16,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{TextTransparency=1}) if qs then TweenService:Create(qs,TweenInfo.new(0.16,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),{Transparency=1}):Play()
end fo:Play() fo.Completed:Wait() if char:GetAttribute("VoiceSession")~=sessionId then return end ql.Text="" ql.TextTransparency=0 if qs then qs.Transparency=0 end for i=1,#newText do if char:GetAttribute("VoiceSession")~=sessionId then return end ql.Text=string.sub(newText,1,i) task.wait((#newText>35) and 0.032 or 0.015) end end) end
local function showThoughtBubble(char,data,sessionId,overrideQuote) local bb=getBillboard(char) if not bb then return end local vfxType=(data and data.vfxType) or "random" local isSong=(data and data.isSong)==true local isSadDeath=(data and data.isSadDeath)==true setHeadParticles(char,true,isSadDeath) if not VfxActivos then bb.Enabled=false return end
local cr=bb:FindFirstChild("CloudRoot") if not cr then return end resetBubbleGeometry(cr) local br=cr:FindFirstChild("EnergyBreachLayer") if br then if isSadDeath then startProgressiveEnergyBreach(cr,sessionId,char) else br.Visible=false end end local sg=cr:FindFirstChild("ShieldGroup") local bl2=sg and sg:FindFirstChild("BorderLayer") local bgg=bl2
and bl2:FindFirstChild("BorderGrad") if bgg then bgg.Color=isSadDeath and ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(115,185,250)),ColorSequenceKeypoint.new(0.50,Color3.fromRGB(130,110,200)),ColorSequenceKeypoint.new(1,Color3.fromRGB(85,135,205))}) or ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.28,COLOR_ROJO),ColorSequenceKeypoint.new(0.50,COLOR_VIOLETA),ColorSequenceKeypoint.new(0.72,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_CELESTE)})
end local hs=cr:FindFirstChild("HeaderSignature") local ntg=hs and hs:FindFirstChild("NameTextGroup") local sc=ntg and ntg:FindFirstChild("ShadowCyan") local sr=ntg and ntg:FindFirstChild("ShadowRed") local hl=ntg and ntg:FindFirstChild("HeaderLbl") local stz=cr:FindFirstChild("SafeTextZone") local qb=stz and stz:FindFirstChild("QuoteBox") local ql=qb
and qb:FindFirstChild("QuoteLbl") local fullText=overrideQuote or (data and (data.quote or data.key)) or "" local heroName=((data and (data.hero or data.char)) or "CHILD"):upper() if hl then hl.Text=heroName end if sc then sc.Text=heroName end if sr then sr.Text=heroName end if activeBillboards[char] then for _,tw in ipairs(activeBillboards[char]) do
if tw then tw:Cancel() end end end activeBillboards[char]={} bb.Enabled=true bb.StudsOffset=Vector3.new(2.15,1.90,0) cr.Visible=true cr.Size=UDim2.new(0.12,0,0.12,0) local tO=TweenService:Create(bb,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{StudsOffset=isSadDeath and Vector3.new(2.55,1.72,0) or Vector3.new(2.55,2.15,0)}) local
tP=TweenService:Create(cr,TweenInfo.new(0.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Size=UDim2.new(1,0,1,0)}) table.insert(activeBillboards[char],tO) table.insert(activeBillboards[char],tP) tO:Play() tP:Play() if sessionId then startCaptionEffectsLoop(char,sessionId,vfxType,isSong,isSadDeath) end if data and data.burnBounce then startBurnBounce(char,sessionId)
end if ql and sessionId then local qs=ql:FindFirstChild("QuoteStroke") or ql:FindFirstChildOfClass("UIStroke") local tg=ql:FindFirstChild("TextLightGrad") if isSadDeath then ql.Font=Enum.Font.SpecialElite if tg then tg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(185,225,255)),ColorSequenceKeypoint.new(0.50,Color3.fromRGB(160,145,215)),ColorSequenceKeypoint.new(1,Color3.fromRGB(140,190,245))})
end else ql.Font=Enum.Font.Bangers if tg then tg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.32,COLOR_ROJO),ColorSequenceKeypoint.new(0.50,COLOR_VIOLETA),ColorSequenceKeypoint.new(0.68,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_CELESTE)}) end end ql.Visible=true ql.TextTransparency=0 if qs then
qs.Transparency=0 end ql.Text="" task.spawn(function() for i=1,#fullText do if char:GetAttribute("VoiceSession")~=sessionId then return end ql.Text=string.sub(fullText,1,i) task.wait(isSadDeath and 0.045 or ((#fullText>35) and 0.032 or 0.015)) end end) end end
local function endVoicelineEffect(char,sessionId) if not char or sessionId==nil then return end if char:GetAttribute("VoiceSession")~=sessionId then return end activeCaptionLoops[char]=nil setHeadParticles(char,false) local bb=charBillboards[char] if bb and bb.Parent then local cr=bb:FindFirstChild("CloudRoot") if cr and cr.Visible then local sh=TweenService:Create(cr,TweenInfo.new(0.26,Enum.EasingStyle.Back,Enum.EasingDirection.In),{Size=UDim2.new(0,0,0,0)})
sh:Play() sh.Completed:Connect(function() if char:GetAttribute("VoiceSession")==sessionId and bb and bb.Parent then cr.Visible=false bb.Enabled=false resetBubbleGeometry(cr) end end) else bb.Enabled=false end end end
local function runBubbleTimeline(char,bubbleData,sessionId,text1,startDelay,splitDelay,text2,isSecondStep,splitDelay2,text3) if not char then return 0 end startDelay=math.max(0,tonumber(startDelay) or 0) splitDelay=math.max(0,tonumber(splitDelay) or 0) splitDelay2=math.max(0,tonumber(splitDelay2) or 0) text1=text1 or "" text2=text2 or "" text3=text3
or "" char:SetAttribute("VoiceSession",sessionId) local function triggerShow() if not char or not char.Parent then return end if char:GetAttribute("VoiceSession")~=sessionId then return end if isSecondStep then transitionBubbleQuote(char,sessionId,text1) else showThoughtBubble(char,bubbleData,sessionId,text1) end if text2~="" then local w1=(splitDelay>0)
and splitDelay or 1.2 task.delay(w1,function() if not char or not char.Parent then return end if char:GetAttribute("VoiceSession")~=sessionId then return end transitionBubbleQuote(char,sessionId,text2) if text3~="" then local w2=(splitDelay2>0) and splitDelay2 or 1.2 task.delay(w2,function() if char and char.Parent and char:GetAttribute("VoiceSession")==sessionId
then transitionBubbleQuote(char,sessionId,text3) end end) end end) end end if startDelay>0 then local bb=charBillboards[char] if not isSecondStep and bb and bb.Parent then bb.Enabled=false end task.delay(startDelay,triggerShow) else triggerShow() end local minVis=startDelay+1.4 if text2~="" then local e1=(splitDelay>0) and splitDelay or 1.2 if text3~=""
then local e2=(splitDelay2>0) and splitDelay2 or 1.2 minVis=startDelay+e1+e2+1.5 else minVis=startDelay+e1+1.5 end elseif splitDelay>0 then minVis=startDelay+splitDelay end return minVis end
local function runStepsOrBubble(char,bubbleData,sessionId,animData,stepIdx,q)
 local key=tostring(animData.id).."_"..tostring(stepIdx) local steps=CustomStepsEdits[key]
 if not steps or #steps==0 then return runBubbleTimeline(char,bubbleData,sessionId,q.t1,q.start,q.split,q.t2,stepIdx>1,q.split2,q.t3) end
 -- Pasos secuenciales: Paso1 -> espera wait1 -> Paso2 -> espera wait2 -> Paso3 ...
 local t1=steps[1] and steps[1].text or "" local w1=steps[1] and round1(steps[1].wait) or 0
 local t2=steps[2] and steps[2].text or "" local w2=steps[2] and round1(steps[2].wait) or 0
 local t3=steps[3] and steps[3].text or "" local w3=steps[3] and round1(steps[3].wait) or 0
 local mv=runBubbleTimeline(char,bubbleData,sessionId,t1,q.start,w1,t2,stepIdx>1,w2,t3)
 -- Pasos 4 en adelante: se muestran despues de los primeros 3, encadenados con sus waits
 if #steps>3 then
  local delayAcc=(q.start or 0)+w1+w2+w3
  for si=4,#steps do
   local st=steps[si] local prevWait=steps[si-1] and round1(steps[si-1].wait) or 0
   task.delay(delayAcc, function() if char and char.Parent and char:GetAttribute("VoiceSession")==sessionId then transitionBubbleQuote(char,sessionId,st.text) end end)
   delayAcc=delayAcc+round1(st.wait)
  end
  mv=math.max(mv, delayAcc+1.5)
 end
 return mv
end
local function scheduleBubbleEnd(char,sessionId,pStart,minVis) if not char then return end local rem=(minVis or 0)-(tick()-pStart) if rem>0.05 then task.delay(rem,function() endVoicelineEffect(char,sessionId) end) else endVoicelineEffect(char,sessionId) end end

-- AUDIO + COOLDOWN
local cachedAudio={} local activeExtraVoices={} local extraSeq={} local extraLastPlay={} local previewSessionToken=0 local activePreviewSounds={}
local function stopAllPreviewSounds() previewSessionToken=previewSessionToken+1 for i=#activePreviewSounds,1,-1 do local s=activePreviewSounds[i] activePreviewSounds[i]=nil if s then pcall(function() s.Looped=false s:Stop() s:Destroy() end) end end return previewSessionToken end
local function sanitizeUrl(url) if type(url)~="string" then return url end return url:gsub("github%.com/([^/]+)/([^/]+)/blob/([^/]+)/(.+)","raw.githubusercontent.com/%1/%2/%3/%4") end
local function getAudioSource(rawSrc,cacheKey,srcType)
 if not rawSrc or rawSrc=="" then return nil end
 if srcType=="id" or tonumber(rawSrc) then return "rbxassetid://"..tostring(rawSrc) end
 if cachedAudio[cacheKey] then return cachedAudio[cacheKey] end
 -- 1) Normalizar a raw.githubusercontent.com (NUNCA github.com/blob, eso da ContentId formatting failed)
 local finalUrl = rawSrc
 if not finalUrl:match("^https?://") then finalUrl = GITHUB_BASE..finalUrl:gsub(" ","%%20") else finalUrl = sanitizeUrl(finalUrl) end
 -- 2) Codificar caracteres que rompen HttpGet / SoundId: espacio, apóstrofe, paréntesis
 finalUrl = finalUrl:gsub(" ", "%%20"):gsub("'", "%%27"):gsub("%(", "%%28"):gsub("%)", "%%29")
 local hash=0 for i=1,#finalUrl do hash=(hash*31+string.byte(finalUrl,i))%1000000007 end
 local safeKey=tostring(cacheKey):gsub("[^%w_]","") local fileName="v22_cr_"..safeKey.."_"..tostring(hash)..".mp3"
 -- 3) Si el cache viejo es HTML / 404 de GitHub, borrarlo. Eso era lo que hacía fallar a pekabe / fire ball / rubber.
 local function isBadBody(b) if type(b)~="string" or #b<500 then return true end local h=b:sub(1,64):lower() if h:find("<html") or h:find("<!doctype") or h:find("not found") then return true end return false end
 if isfile and isfile(fileName) then
  local okDel=false pcall(function() if readfile then local d=readfile(fileName) if isBadBody(d) then if delfile then delfile(fileName) end end end end)
 end
 if not (isfile and isfile(fileName)) then
  local body=nil
  -- Intento 1: http_request (executor) - el mas confiable para raw.githubusercontent
  pcall(function()
   local _reqFns={} if type(http_request)=="function" then table.insert(_reqFns,http_request) end if type(syn)=="table" and type(syn.request)=="function" then table.insert(_reqFns,syn.request) end if type(request)=="function" then table.insert(_reqFns,request) end for _,fn in ipairs(_reqFns) do
    if not body and fn then local res=fn({Url=finalUrl, Method="GET", Headers={["User-Agent"]="Mozilla/5.0", ["Accept"]="audio/mpeg"}}) if res and res.Body and not isBadBody(res.Body) then body=res.Body end end
   end
  end)
  -- Intento 2: game:HttpGet
  if not body then pcall(function() local b=game:HttpGet(finalUrl) if b and not isBadBody(b) then body=b end end) end
  -- Intento 3: con ?raw=1 por si GitHub redirige
  if not body then pcall(function() local b=game:HttpGet(finalUrl.."?raw=1") if b and not isBadBody(b) then body=b end end) end
  if not body then
   warn("[Voicelines] No se pudo descargar audio, se muestra solo globo: "..tostring(finalUrl))
   return nil -- NUNCA regresar un https://github.com/... como SoundId, eso es el ContentId formatting failed
  end
  local okW=pcall(function() if writefile then writefile(fileName, body) end end)
  if not okW then return nil end
 end
 if getasset then local ok,asset=pcall(function() return safeGetAsset(fileName) end) if ok and asset and type(asset)=="string" and asset~="" then cachedAudio[cacheKey]=asset return asset end end
 return nil -- si no hay asset local, no regresar URL http
end
local function stopAllActiveVoices() stopAllPreviewSounds() for idx,info in pairs(activeExtraVoices) do if info.sound then pcall(function() info.sound:Stop() info.sound:Destroy() end) end if info.char and info.sessionId then endVoicelineEffect(info.char,info.sessionId) end activeExtraVoices[idx]=nil end end
local function stopMainExtraForChar(char) for idx,info in pairs(activeExtraVoices) do if info.char==char and not info.noCancel and info.sound then local s=info.sound activeExtraVoices[idx]=nil pcall(function() local tw=TweenService:Create(s,TweenInfo.new(0.2,Enum.EasingStyle.Sine),{Volume=0}) tw:Play() tw.Completed:Connect(function() pcall(function()
s:Stop() s:Destroy() end) end) end) end end end
local function playExtraVoiceline(animData,targetChar,animTrack,forceIndex,isPreview)
 if not VoicelinesActivas and not isPreview then return end targetChar=targetChar or player.Character if not targetChar then warn("[Voicelines] TEST sin personaje, espera a que cargue tu char y dale otra vez") return end if SoloMisVoces and not isPreview and targetChar~=player.Character then return end
 local myPreviewToken=nil if isPreview then myPreviewToken=stopAllPreviewSounds() end
 if not isPreview then for _,s in pairs(activeExtraVoices) do if s.char==targetChar and s.animId==animData.id then return end end end
 local now=tick()
 -- COOLDOWN: si cooldown>0 y no pasaron esos segundos desde el ultimo play, no suena
 local cd = tonumber(animData.cooldown) or 0
 if not isPreview and cd>0 and (now-(extraLastPlay[animData.id] or -999) < cd) then return end
 if not isPreview and cd==0 and (animData.group=="main" or animData.group=="main_nocancel") and (now-(extraLastPlay[animData.id] or 0) < 0.15) then return end
 extraLastPlay[animData.id]=now
 local sessionId=tick() local cancelled=false
 -- burnBounce solo si este clip es el de Burn
 local clipForBounce = forceIndex -- en preview/cycle se calcula abajo, se vuelve a checar en startClip
 local bubbleData={hero=animData.char,char=animData.char,vfxType="response",isSadDeath=false,burnBounce=false}
 if not isPreview then stopMainExtraForChar(targetChar) else pcall(function() local sid=targetChar and targetChar:GetAttribute("VoiceSession") if sid then endVoicelineEffect(targetChar, sid) end end) end local currentSounds={}
 local function finishSession(ps,mv) scheduleBubbleEnd(targetChar,sessionId,ps or tick(),mv or 0) end
 local function onCancel() if cancelled then return end cancelled=true local stopped=false for _,s in ipairs(currentSounds) do if s and s.sound and not s.noCancel then stopped=true if s.idx then activeExtraVoices[s.idx]=nil end pcall(function() local tw=TweenService:Create(s.sound,TweenInfo.new(0.2,Enum.EasingStyle.Sine),{Volume=0}) tw:Play() tw.Completed:Connect(function()
pcall(function() s.sound:Stop() s.sound:Destroy() end) end) end) end end if stopped then endVoicelineEffect(targetChar,sessionId) end end
 if animTrack and animData.group~="main_nocancel" then animTrack.Stopped:Connect(onCancel) end
 if animData.mode=="chain" and not forceIndex then
  local function playChainStep(stepIdx)
   if cancelled or (not VoicelinesActivas and not isPreview) then return end
   if isPreview and myPreviewToken~=previewSessionToken then return end
   if stepIdx>#animData.files then finishSession(tick(),0) return end
   local dly=(stepIdx==2 and 0.15) or (stepIdx==3 and 0.5) or 0
   if dly>0 then task.wait(dly) end
   if cancelled or (not VoicelinesActivas and not isPreview) then return end
   local vk=tostring(animData.id).."_"..tostring(stepIdx)
   local vol=getClipVolume(vk,animData.defaultVols[stepIdx] or 3.0)
   local q=getEffectiveQuoteSpec(animData,stepIdx)
   local nc=(not isPreview) and ((animData.group=="main_nocancel") or (animData.nocancel and animData.nocancel[stepIdx]==true))
   local src=getAudioSource(animData.files[stepIdx],"extra_"..animData.id.."_"..stepIdx,"url")
   if not src then local _ps=tick() local _mv=runStepsOrBubble(targetChar,bubbleData,sessionId,animData,stepIdx,q) warn("[Voicelines] Sin audio para clip "..tostring(stepIdx).." ("..tostring(animData.name).."), solo globo") task.delay(math.max(0.5,_mv),function() if not cancelled then playChainStep(stepIdx+1) end end) return end
   local ps=tick()
   bubbleData.burnBounce=(animData.burnClip==stepIdx)
   local mv=runStepsOrBubble(targetChar,bubbleData,sessionId,animData,stepIdx,q)
   if type(src)=="string" and src:match("^https?://") then finishSession(ps,mv) return end
   local sound=Instance.new("Sound")
   sound.SoundId=src
   sound.Volume=math.clamp(vol,0,10)
   sound.Looped=false
   sound:SetAttribute("IsCustomVoice",true)
   sound.Parent=player:WaitForChild("PlayerGui")
   if isPreview then table.insert(activePreviewSounds,sound) end
   local idx2=#activeExtraVoices+1
   local si={sound=sound,char=targetChar,animId=animData.id,sessionId=sessionId,noCancel=nc,idx=idx2}
   activeExtraVoices[idx2]=si
   table.insert(currentSounds,si)
   local done=false
   local function ns()
    if done then return end
    done=true
    activeExtraVoices[idx2]=nil
    pcall(function() sound:Stop() sound:Destroy() end)
    if stepIdx>=#animData.files then finishSession(ps,mv) else playChainStep(stepIdx+1) end
   end
   sound.Ended:Connect(ns)
   task.delay(10,ns)
   sound:Play()
  end
  task.spawn(function() playChainStep(1) end)
 else
  local clipIdx=forceIndex if not clipIdx then local ck=targetChar.Name extraSeq[ck]=extraSeq[ck] or {} local sp=extraSeq[ck][animData.id] or 1 if sp>#animData.files then sp=1 end clipIdx=sp extraSeq[ck][animData.id]=(sp % #animData.files)+1 end
  local vk=tostring(animData.id).."_"..tostring(clipIdx) local vol=getClipVolume(vk,animData.defaultVols[clipIdx] or 3.0) local q=getEffectiveQuoteSpec(animData,clipIdx) local nc=(not isPreview) and ((animData.group=="main_nocancel") or (animData.nocancel and animData.nocancel[clipIdx]==true)) local ad=math.max(0,tonumber(q.audioDelay) or 0)
  local function startClip() if cancelled or (not VoicelinesActivas and not isPreview) then return end if isPreview and myPreviewToken~=previewSessionToken then return end local src=getAudioSource(animData.files[clipIdx],"extra_"..animData.id.."_"..clipIdx,"url")
   -- Si no hay audio (Are you...), solo muestra el globo
   local ps=tick() bubbleData.burnBounce=(animData.burnClip==clipIdx) local mv=runStepsOrBubble(targetChar,bubbleData,sessionId,animData,clipIdx,q)
   if not src then warn("[Voicelines] Sin audio para "..tostring(animData.name).." clip "..tostring(clipIdx)..", solo globo") finishSession(ps,mv) return end
   if type(src)=="string" and src:match("^https?://") then finishSession(ps,mv) return end local sound=Instance.new("Sound") sound.SoundId=src sound.Volume=math.clamp(vol,0,10) sound.Looped=false sound:SetAttribute("IsCustomVoice",true) sound.Parent=player:WaitForChild("PlayerGui") -- DELTA: siempre PlayerGui, nunca CoreGui if isPreview then table.insert(activePreviewSounds,sound) end local idx=#activeExtraVoices+1 local si={sound=sound,char=targetChar,animId=animData.id,sessionId=sessionId,noCancel=nc,idx=idx} activeExtraVoices[idx]=si table.insert(currentSounds,si) local fin=false local function onDone() if fin then return end fin=true activeExtraVoices[idx]=nil pcall(function() sound:Stop() sound:Destroy() end) finishSession(ps,mv) end sound.Ended:Connect(onDone) task.delay(10,onDone) sound:Play() end
  if ad>0 then task.delay(ad,startClip) else startClip() end
 end
end -- V20 FIX: faltaba este end para cerrar playExtraVoiceline (por eso Lua ni arrancaba)
end

-- GUI SOLO 4 TABS
pcall(function() local _pg2=player:FindFirstChild("PlayerGui") if _pg2 and _pg2:FindFirstChild("OmegaPremiumUI") then _pg2.OmegaPremiumUI:Destroy() end if CoreGui:FindFirstChild("OmegaPremiumUI") then CoreGui.OmegaPremiumUI:Destroy() end end)
local ui=Instance.new("ScreenGui") ui.Name="OmegaPremiumUI" ui.ResetOnSpawn=false
-- DELTA SAFE: Parent a PlayerGui, no a CoreGui / gethui / protect_gui (eso es lo que te tiraba nil en Delta)
local _pgOk,_pg = pcall(function() return player:WaitForChild("PlayerGui") end) if _pgOk and _pg then ui.Parent=_pg else ui.Parent=CoreGui end
local mainFrame=Instance.new("Frame") mainFrame.Size=UDim2.new(0,500,0,620) mainFrame.Position=UDim2.new(0.5,-250,0.5,-310) mainFrame.BackgroundColor3=Color3.fromRGB(12,12,16) mainFrame.BorderSizePixel=0 mainFrame.ClipsDescendants=true mainFrame.Active=true mainFrame.Parent=ui Instance.new("UICorner",mainFrame).CornerRadius=UDim.new(0,16)
local mainStroke=Instance.new("UIStroke",mainFrame) mainStroke.Color=COLOR_CELESTE mainStroke.Thickness=1.5 mainStroke.Transparency=0.5 mainFrame.Size=UDim2.new(0,0,0,0) TweenService:Create(mainFrame,TweenInfo.new(0.6,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(0,500,0,620)}):Play()
task.spawn(function() while task.wait() do if not mainFrame or not mainFrame.Parent then break end mainStroke.Color=GLOBAL_PALETTE[(math.floor(tick()*1.2)%#GLOBAL_PALETTE)+1] end end)
local topBar=Instance.new("Frame") topBar.Size=UDim2.new(1,0,0,52) topBar.BackgroundTransparency=1 topBar.Active=true topBar.Parent=mainFrame
local title=Instance.new("TextLabel") title.Size=UDim2.new(0,250,1,0) title.Position=UDim2.new(0,16,0,0) title.BackgroundTransparency=1 title.Text="CHAMPIONS RISE VOICELINES - V22 DELTA" title.TextColor3=Color3.fromRGB(255,255,255) title.Font=Enum.Font.GothamBlack title.TextSize=14 title.TextXAlignment=Enum.TextXAlignment.Left title.Parent=topBar local
tg=Instance.new("UIGradient",title) tg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.5,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_VIOLETA)})
local vfxBtn=Instance.new("TextButton") vfxBtn.Size=UDim2.new(0,62,0,24) vfxBtn.Position=UDim2.new(1,-214,0.5,-12) vfxBtn.BackgroundColor3=VfxActivos and Color3.fromRGB(70,110,240) or Color3.fromRGB(45,45,55) vfxBtn.Text=VfxActivos and "VFX: ON" or "VFX: OFF" vfxBtn.TextColor3=Color3.fromRGB(255,255,255) vfxBtn.Font=Enum.Font.GothamBold vfxBtn.TextSize=10
vfxBtn.Parent=topBar Instance.new("UICorner",vfxBtn).CornerRadius=UDim.new(1,0)
vfxBtn.MouseButton1Click:Connect(function() VfxActivos=not VfxActivos vfxBtn.Text=VfxActivos and "VFX: ON" or "VFX: OFF" TweenService:Create(vfxBtn,TweenInfo.new(0.25),{BackgroundColor3=VfxActivos and Color3.fromRGB(70,110,240) or Color3.fromRGB(45,45,55)}):Play() if not VfxActivos then for ch,bb in pairs(charBillboards) do setHeadParticles(ch,false)
if bb then bb.Enabled=false end end end saveConfig() end)
local switchBg=Instance.new("Frame") switchBg.Size=UDim2.new(0,46,0,24) switchBg.Position=UDim2.new(1,-144,0.5,-12) switchBg.BackgroundColor3=Color3.fromRGB(80,220,120) switchBg.Parent=topBar Instance.new("UICorner",switchBg).CornerRadius=UDim.new(1,0)
local switchKnob=Instance.new("Frame") switchKnob.Size=UDim2.new(0,20,0,20) switchKnob.Position=UDim2.new(1,-22,0.5,-10) switchKnob.BackgroundColor3=Color3.fromRGB(255,255,255) switchKnob.Parent=switchBg Instance.new("UICorner",switchKnob).CornerRadius=UDim.new(1,0)
local switchBtn=Instance.new("TextButton") switchBtn.Size=UDim2.new(1,0,1,0) switchBtn.BackgroundTransparency=1 switchBtn.Text="" switchBtn.Parent=switchBg
switchBtn.MouseButton1Click:Connect(function() VoicelinesActivas=not VoicelinesActivas if VoicelinesActivas then TweenService:Create(switchBg,TweenInfo.new(0.3),{BackgroundColor3=Color3.fromRGB(80,220,120)}):Play() TweenService:Create(switchKnob,TweenInfo.new(0.3,Enum.EasingStyle.Back),{Position=UDim2.new(1,-22,0.5,-10)}):Play() else TweenService:Create(switchBg,TweenInfo.new(0.3),{BackgroundColor3=Color3.fromRGB(60,60,70)}):Play()
TweenService:Create(switchKnob,TweenInfo.new(0.3,Enum.EasingStyle.Back),{Position=UDim2.new(0,2,0.5,-10)}):Play() stopAllActiveVoices() end end)
local minBtn=Instance.new("TextButton") minBtn.Size=UDim2.new(0,36,1,0) minBtn.Position=UDim2.new(1,-86,0,0) minBtn.BackgroundTransparency=1 minBtn.Text="—" minBtn.TextColor3=Color3.fromRGB(180,180,200) minBtn.Font=Enum.Font.GothamBold minBtn.TextSize=16 minBtn.Parent=topBar
local closeBtn=Instance.new("TextButton") closeBtn.Size=UDim2.new(0,36,1,0) closeBtn.Position=UDim2.new(1,-44,0,0) closeBtn.BackgroundTransparency=1 closeBtn.Text="×" closeBtn.TextColor3=Color3.fromRGB(255,100,100) closeBtn.Font=Enum.Font.GothamBold closeBtn.TextSize=24 closeBtn.Parent=topBar
do local dt,di,ds,sp topBar.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dt=true ds=i.Position sp=mainFrame.Position i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dt=false end end) end end) topBar.InputChanged:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch then di=i end end) UserInputService.InputChanged:Connect(function(i) if i==di and dt then local d=i.Position-ds mainFrame.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end) end
local minimized=false minBtn.MouseButton1Click:Connect(function() minimized=not minimized TweenService:Create(mainFrame,TweenInfo.new(0.5,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=minimized and UDim2.new(0,500,0,52) or UDim2.new(0,500,0,620)}):Play() end)
closeBtn.MouseButton1Click:Connect(function() saveConfig() stopAllActiveVoices() local tw=TweenService:Create(mainFrame,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.In),{Size=UDim2.new(0,0,0,0)}) tw:Play() tw.Completed:Connect(function() ui:Destroy() end) end)
local tabBarFrame=Instance.new("Frame") tabBarFrame.Size=UDim2.new(1,-30,0,42) tabBarFrame.Position=UDim2.new(0,15,0,54) tabBarFrame.BackgroundColor3=Color3.fromRGB(18,18,25) tabBarFrame.Parent=mainFrame Instance.new("UICorner",tabBarFrame).CornerRadius=UDim.new(0,10)
local tabScroll=Instance.new("ScrollingFrame") tabScroll.Size=UDim2.new(1,-8,1,-4) tabScroll.Position=UDim2.new(0,4,0,2) tabScroll.BackgroundTransparency=1 tabScroll.ScrollingDirection=Enum.ScrollingDirection.X tabScroll.ScrollBarThickness=3 tabScroll.ScrollBarImageColor3=Color3.fromRGB(110,130,185) tabScroll.CanvasSize=UDim2.new(0,0,0,0) tabScroll.Parent=tabBarFrame
local tabLayout=Instance.new("UIListLayout",tabScroll) tabLayout.FillDirection=Enum.FillDirection.Horizontal tabLayout.VerticalAlignment=Enum.VerticalAlignment.Center tabLayout.Padding=UDim.new(0,6) tabLayout.SortOrder=Enum.SortOrder.LayoutOrder
RunService.RenderStepped:Connect(function() if tabScroll and tabScroll.Parent then tabScroll.CanvasSize=UDim2.new(0,tabLayout.AbsoluteContentSize.X+8,0,0) end end)
local TAB_DEFS={{id="CHILD",label="CHILD",color=Color3.fromRGB(95,165,255)},{id="ZATANNA",label="ZATANNA",color=Color3.fromRGB(185,125,255)},{id="AGATHA",label="AGATHA",color=Color3.fromRGB(220,75,135)},{id="COLOR GLOB",label="COLOR GLOB",color=Color3.fromRGB(65,155,235)},{id="BURN EDITOR",label="BURN EDITOR",color=Color3.fromRGB(255,170,40)},{id="EDITOR",label="EDITOR",color=Color3.fromRGB(80,220,130)},{id="PASOS",label="PASOS",color=Color3.fromRGB(255,120,200)},{id="CONFIGURACIÓN",label="CONFIGURACIÓN",color=Color3.fromRGB(200,200,220)}}
local tabButtons={} local tabPages={}
local function createScrollPage(name) local sc=Instance.new("ScrollingFrame") sc.Name="TabPage_"..name sc.Size=UDim2.new(1,-30,1,-112) sc.Position=UDim2.new(0,15,0,104) sc.BackgroundTransparency=1 sc.ScrollBarThickness=4 sc.ScrollBarImageColor3=Color3.fromRGB(100,100,130) sc.Visible=false sc.Parent=mainFrame local ly=Instance.new("UIListLayout",sc)
ly.Padding=UDim.new(0,10) ly.SortOrder=Enum.SortOrder.LayoutOrder RunService.RenderStepped:Connect(function() if sc and sc.Parent then sc.CanvasSize=UDim2.new(0,0,0,ly.AbsoluteContentSize.Y+20) end end) return sc end
local function selectTab(tabId) for _,def in ipairs(TAB_DEFS) do local sel=(def.id==tabId) local btn=tabButtons[def.id] local page=tabPages[def.id] if page then page.Visible=sel end if btn then TweenService:Create(btn,TweenInfo.new(0.22),{BackgroundColor3=sel and def.color or Color3.fromRGB(24,24,34),TextColor3=sel and Color3.fromRGB(255,255,255) or
Color3.fromRGB(155,160,185)}):Play() end end end
for idx,def in ipairs(TAB_DEFS) do local btn=Instance.new("TextButton") btn.Name="TabBtn_"..def.id btn.LayoutOrder=idx btn.Size=UDim2.new(0,math.max(82,#def.label*8+20),0,30) btn.BackgroundColor3=Color3.fromRGB(24,24,34) btn.Text=def.label btn.TextColor3=Color3.fromRGB(155,160,185) btn.Font=Enum.Font.GothamBlack btn.TextSize=11 btn.Parent=tabScroll
Instance.new("UICorner",btn).CornerRadius=UDim.new(0,8) tabButtons[def.id]=btn if def.id=="COLOR GLOB" or def.id=="BURN EDITOR" or def.id=="CONFIGURACIÓN" then local fr=Instance.new("Frame") fr.Name="CustomTab_"..def.id fr.Size=UDim2.new(1,-30,1,-112) fr.Position=UDim2.new(0,15,0,104) fr.BackgroundTransparency=1 fr.Visible=false fr.Parent=mainFrame
tabPages[def.id]=fr else tabPages[def.id]=createScrollPage(def.id) end btn.MouseButton1Click:Connect(function() selectTab(def.id) end) end
local function createVoicelineCard(parentScroll,config) local accent=GLOBAL_PALETTE[((config.order or 1)%#GLOBAL_PALETTE)+1] local clips=config.clips or {} local show=(#clips>1) local srh=46 local ch=show and (64+(#clips*(srh+4))) or 64 local row=Instance.new("Frame") row.Size=UDim2.new(1,-10,0,ch) row.BackgroundColor3=Color3.fromRGB(20,20,26) row.LayoutOrder=config.order
or 1 row.Parent=parentScroll Instance.new("UICorner",row).CornerRadius=UDim.new(0,12) local rs=Instance.new("UIStroke",row) rs.Color=Color3.fromRGB(40,40,50) rs.Thickness=1 row.MouseEnter:Connect(function() TweenService:Create(rs,TweenInfo.new(0.25),{Color=accent}):Play() end) row.MouseLeave:Connect(function() TweenService:Create(rs,TweenInfo.new(0.25),{Color=Color3.fromRGB(40,40,50)}):Play()
end) local dot=Instance.new("Frame") dot.Size=UDim2.new(0,8,0,8) dot.Position=UDim2.new(0,14,0,17) dot.BackgroundColor3=accent dot.Parent=row Instance.new("UICorner",dot).CornerRadius=UDim.new(1,0) local lbl=Instance.new("TextLabel") lbl.Size=UDim2.new(1,-110,0,24) lbl.Position=UDim2.new(0,28,0,9) lbl.BackgroundTransparency=1 lbl.Text=config.title..(config.badge
and ("  ["..config.badge.."]") or "") lbl.TextColor3=Color3.fromRGB(255,255,255) lbl.Font=Enum.Font.GothamBold lbl.TextSize=13 lbl.TextXAlignment=Enum.TextXAlignment.Left lbl.TextTruncate=Enum.TextTruncate.AtEnd lbl.Parent=row local pv=Instance.new("TextButton") pv.Size=UDim2.new(0,74,0,24) pv.Position=UDim2.new(1,-86,0,9) pv.BackgroundColor3=Color3.fromRGB(36,38,52)
pv.Text="PREVIEW" pv.TextColor3=Color3.fromRGB(220,225,255) pv.Font=Enum.Font.GothamBlack pv.TextSize=10 pv.Parent=row Instance.new("UICorner",pv).CornerRadius=UDim.new(0,7) pv.MouseButton1Click:Connect(function() if config.onPreviewAll then config.onPreviewAll() elseif clips[1] and clips[1].onPreview then clips[1].onPreview() end end) local sBg=Instance.new("Frame")
sBg.Size=UDim2.new(1,-82,0,10) sBg.Position=UDim2.new(0,14,0,42) sBg.BackgroundColor3=Color3.fromRGB(10,10,14) sBg.Parent=row Instance.new("UICorner",sBg).CornerRadius=UDim.new(1,0) local cv=getClipVolume(config.volKey,config.defVol) local sFill=Instance.new("Frame") sFill.Size=UDim2.new(math.clamp(cv/10,0,1),0,1,0) sFill.BackgroundColor3=Color3.fromRGB(255,255,255)
sFill.Parent=sBg Instance.new("UICorner",sFill).CornerRadius=UDim.new(1,0) local fg=Instance.new("UIGradient",sFill) fg.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.5,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_VIOLETA)}) local vt=Instance.new("TextLabel") vt.Size=UDim2.new(0,44,0,18) vt.Position=UDim2.new(1,-56,0,38)
vt.BackgroundTransparency=1 vt.Text=math.floor((cv/10)*100).."%" vt.TextColor3=Color3.fromRGB(200,200,220) vt.Font=Enum.Font.GothamBold vt.TextSize=11 vt.Parent=row local updaters={} local drag=false local function upd(input) local r=math.clamp((input.Position.X-sBg.AbsolutePosition.X)/sBg.AbsoluteSize.X,0,1) TweenService:Create(sFill,TweenInfo.new(0.05,Enum.EasingStyle.Sine),{Size=UDim2.new(r,0,1,0)}):Play()
vt.Text=math.floor(r*100).."%" local nv=math.max(0.1,r*10) VolumeData[config.volKey]=nv if config.onVolChange then config.onVolChange(nv) end for _,f in ipairs(updaters) do f(nv) end end sBg.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true upd(i) end end) UserInputService.InputChanged:Connect(function(i)
if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then upd(i) end end) UserInputService.InputEnded:Connect(function(i) if drag and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then drag=false saveConfig() end end) if show then for cIdx,clip
in ipairs(clips) do local yOff=60+(cIdx-1)*(srh+4) local sf=Instance.new("Frame") sf.Size=UDim2.new(1,-24,0,srh) sf.Position=UDim2.new(0,12,0,yOff) sf.BackgroundColor3=Color3.fromRGB(14,14,20) sf.Parent=row Instance.new("UICorner",sf).CornerRadius=UDim.new(0,8) local tl=Instance.new("TextLabel") tl.Size=UDim2.new(1,-48,0,20) tl.Position=UDim2.new(0,10,0,3)
tl.BackgroundTransparency=1 tl.Text=clip.label tl.TextColor3=Color3.fromRGB(185,195,225) tl.Font=Enum.Font.GothamSemibold tl.TextSize=11 tl.TextXAlignment=Enum.TextXAlignment.Left tl.TextTruncate=Enum.TextTruncate.AtEnd tl.Parent=sf local pm=Instance.new("TextButton") pm.Size=UDim2.new(0,28,0,18) pm.Position=UDim2.new(1,-34,0,4) pm.BackgroundColor3=Color3.fromRGB(55,95,210)
pm.Text="▶" pm.TextColor3=Color3.fromRGB(255,255,255) pm.Font=Enum.Font.GothamBold pm.TextSize=9 pm.Parent=sf Instance.new("UICorner",pm).CornerRadius=UDim.new(0,5) pm.MouseButton1Click:Connect(function() if clip.onPreview then clip.onPreview() end end) local cvk=clip.volKey or (config.volKey.."_"..tostring(cIdx)) local cVol=getClipVolume(cvk,clip.defVol
or config.defVol or 3.0) local ssBg=Instance.new("Frame") ssBg.Size=UDim2.new(1,-64,0,7) ssBg.Position=UDim2.new(0,10,0,30) ssBg.BackgroundColor3=Color3.fromRGB(8,8,12) ssBg.Parent=sf Instance.new("UICorner",ssBg).CornerRadius=UDim.new(1,0) local ssFill=Instance.new("Frame") ssFill.Size=UDim2.new(math.clamp(cVol/10,0,1),0,1,0) ssFill.BackgroundColor3=Color3.fromRGB(255,255,255)
ssFill.Parent=ssBg Instance.new("UICorner",ssFill).CornerRadius=UDim.new(1,0) local sg2=Instance.new("UIGradient",ssFill) sg2.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,COLOR_CELESTE),ColorSequenceKeypoint.new(0.5,COLOR_ROJO),ColorSequenceKeypoint.new(1,COLOR_VIOLETA)}) local svt=Instance.new("TextLabel") svt.Size=UDim2.new(0,40,0,14) svt.Position=UDim2.new(1,-46,0,26)
svt.BackgroundTransparency=1 svt.Text=math.floor((cVol/10)*100).."%" svt.TextColor3=Color3.fromRGB(165,175,205) svt.Font=Enum.Font.GothamBold svt.TextSize=10 svt.Parent=sf table.insert(updaters,function(mv) local r=math.clamp(mv/10,0,1) ssFill.Size=UDim2.new(r,0,1,0) svt.Text=math.floor(r*100).."%" VolumeData[cvk]=mv end) local ds2=false local function
upd2(input) local r=math.clamp((input.Position.X-ssBg.AbsolutePosition.X)/ssBg.AbsoluteSize.X,0,1) TweenService:Create(ssFill,TweenInfo.new(0.05,Enum.EasingStyle.Sine),{Size=UDim2.new(r,0,1,0)}):Play() svt.Text=math.floor(r*100).."%" local nsv=math.max(0.1,r*10) VolumeData[cvk]=nsv if clip.onVolChange then clip.onVolChange(nsv) end end ssBg.InputBegan:Connect(function(i)
if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then ds2=true upd2(i) end end) UserInputService.InputChanged:Connect(function(i) if ds2 and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then upd2(i) end end) UserInputService.InputEnded:Connect(function(i)
if ds2 and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then ds2=false saveConfig() end end) end end end
do for _,cn in ipairs({"CHILD","ZATANNA","AGATHA"}) do local page=tabPages[cn] local ord=1 for _,d in ipairs(EXTRA_ANIM_DATA) do if d.char==cn and not d.hidden then local items={} for i,dn in ipairs(d.displayNames) do local ci=i local vk=tostring(d.id).."_"..tostring(ci) table.insert(items,{label=ci..". "..dn,volKey=vk,defVol=d.defaultVols[ci] or 3.0,onPreview=function()
playExtraVoiceline(d,player.Character,nil,ci,true) end}) end createVoicelineCard(page,{title=d.name,badge=d.mode:upper(),order=ord,volKey=tostring(d.id).."_1",defVol=d.defaultVols[1] or 3.0,onPreviewAll=function() playExtraVoiceline(d,player.Character,nil,nil,true) end,onVolChange=function(nv) for idx=1,#d.files do VolumeData[tostring(d.id).."_"..tostring(idx)]=nv
end end,clips=items}) ord=ord+1 end end end end
do local c=tabPages["COLOR GLOB"] local ic=Instance.new("Frame") ic.Size=UDim2.new(1,-6,0,106) ic.Position=UDim2.new(0,3,0,2) ic.BackgroundColor3=Color3.fromRGB(20,20,26) ic.Parent=c Instance.new("UICorner",ic).CornerRadius=UDim.new(0,12) local ih=Instance.new("TextLabel") ih.Size=UDim2.new(1,-24,0,20) ih.Position=UDim2.new(0,12,0,8) ih.BackgroundTransparency=1
ih.Text="COLOR INTERIOR DEL GLOBO (HEX)" ih.TextColor3=Color3.fromRGB(185,195,220) ih.Font=Enum.Font.GothamBlack ih.TextSize=11 ih.TextXAlignment=Enum.TextXAlignment.Left ih.Parent=ic local hex=Instance.new("TextBox") hex.Size=UDim2.new(1,-72,0,34) hex.Position=UDim2.new(0,12,0,31) hex.BackgroundColor3=Color3.fromRGB(12,12,18) hex.PlaceholderText="#B4C0CD"
hex.PlaceholderColor3=Color3.fromRGB(115,120,140) hex.Text=CustomGlobeHex or "" hex.TextColor3=Color3.fromRGB(255,255,255) hex.Font=Enum.Font.GothamBold hex.TextSize=14 hex.ClearTextOnFocus=false hex.Parent=ic Instance.new("UICorner",hex).CornerRadius=UDim.new(0,8) local ps=Instance.new("Frame") ps.Size=UDim2.new(0,40,0,34) ps.Position=UDim2.new(1,-52,0,31)
ps.BackgroundColor3=CustomGlobeColor or Color3.fromRGB(180,192,205) ps.BorderSizePixel=0 ps.Parent=ic Instance.new("UICorner",ps).CornerRadius=UDim.new(0,8) hex:GetPropertyChangedSignal("Text"):Connect(function() local col=parseHexColor(hex.Text) if col then ps.BackgroundColor3=col end end) local ap=Instance.new("TextButton") ap.Size=UDim2.new(0.5,-16,0,28)
ap.Position=UDim2.new(0,12,0,71) ap.BackgroundColor3=Color3.fromRGB(65,115,240) ap.Text="APLICAR" ap.TextColor3=Color3.fromRGB(255,255,255) ap.Font=Enum.Font.GothamBlack ap.TextSize=11 ap.Parent=ic Instance.new("UICorner",ap).CornerRadius=UDim.new(0,8) local sv=Instance.new("TextButton") sv.Size=UDim2.new(0.5,-16,0,28) sv.Position=UDim2.new(0.5,4,0,71)
sv.BackgroundColor3=Color3.fromRGB(35,35,46) sv.Text="+ GUARDAR EN LISTA" sv.TextColor3=Color3.fromRGB(220,225,245) sv.Font=Enum.Font.GothamBlack sv.TextSize=11 sv.Parent=ic Instance.new("UICorner",sv).CornerRadius=UDim.new(0,8) local ac=Instance.new("Frame") ac.Size=UDim2.new(1,-6,0,72) ac.Position=UDim2.new(0,3,0,116) ac.BackgroundColor3=Color3.fromRGB(20,20,26)
ac.Parent=c Instance.new("UICorner",ac).CornerRadius=UDim.new(0,12) local asw=Instance.new("Frame") asw.Size=UDim2.new(0,44,0,44) asw.Position=UDim2.new(0,12,0.5,-22) asw.BackgroundColor3=CustomGlobeColor or SHIELD_MID_BLUE asw.BorderSizePixel=0 asw.Parent=ac Instance.new("UICorner",asw).CornerRadius=UDim.new(0,9) local anb=Instance.new("TextBox") anb.Size=UDim2.new(1,-150,0,24)
anb.Position=UDim2.new(0,66,0,12) anb.BackgroundColor3=Color3.fromRGB(12,12,18) anb.Text=CustomGlobeName anb.PlaceholderText="Renombrar color..." anb.TextColor3=Color3.fromRGB(255,255,255) anb.Font=Enum.Font.GothamBold anb.TextSize=12 anb.TextXAlignment=Enum.TextXAlignment.Left anb.ClearTextOnFocus=false anb.Parent=ac Instance.new("UICorner",anb).CornerRadius=UDim.new(0,6)
Instance.new("UIPadding",anb).PaddingLeft=UDim.new(0,8) local ahl=Instance.new("TextLabel") ahl.Size=UDim2.new(1,-150,0,18) ahl.Position=UDim2.new(0,68,0,41) ahl.BackgroundTransparency=1 ahl.Text=CustomGlobeHex and ("ACTIVO: "..CustomGlobeHex) or "ACTIVO: DEFAULT SHIELD" ahl.TextColor3=Color3.fromRGB(165,175,200) ahl.Font=Enum.Font.GothamBold ahl.TextSize=11
ahl.TextXAlignment=Enum.TextXAlignment.Left ahl.Parent=ac local cp=Instance.new("TextButton") cp.Size=UDim2.new(0,68,0,28) cp.Position=UDim2.new(1,-78,0.5,-14) cp.BackgroundColor3=Color3.fromRGB(36,38,52) cp.Text="COPIAR" cp.TextColor3=Color3.fromRGB(220,230,255) cp.Font=Enum.Font.GothamBlack cp.TextSize=11 cp.Parent=ac Instance.new("UICorner",cp).CornerRadius=UDim.new(0,8)
anb.FocusLost:Connect(function() local nn=anb.Text:gsub("^%s+",""):gsub("%s+$","") if nn=="" then nn=CustomGlobeHex or "Color Personalizado" anb.Text=nn end CustomGlobeName=nn saveConfig() end) cp.MouseButton1Click:Connect(function() local tc=CustomGlobeHex or "#B4C0CD" if copyToClipboard then pcall(copyToClipboard,tc) end cp.Text="COPIADO" task.delay(1.1,function()
if cp and cp.Parent then cp.Text="COPIAR" end end) end) local sh=Instance.new("TextLabel") sh.Size=UDim2.new(1,-8,0,20) sh.Position=UDim2.new(0,4,0,196) sh.BackgroundTransparency=1 sh.Text="COLORES GUARDADOS" sh.TextColor3=Color3.fromRGB(155,165,190) sh.Font=Enum.Font.GothamBlack sh.TextSize=11 sh.TextXAlignment=Enum.TextXAlignment.Left sh.Parent=c
local ss=Instance.new("ScrollingFrame") ss.Size=UDim2.new(1,-6,1,-222) ss.Position=UDim2.new(0,3,0,218) ss.BackgroundTransparency=1 ss.ScrollBarThickness=4 ss.ScrollBarImageColor3=Color3.fromRGB(100,100,130) ss.Parent=c local sll=Instance.new("UIListLayout",ss) sll.Padding=UDim.new(0,8) sll.SortOrder=Enum.SortOrder.LayoutOrder RunService.RenderStepped:Connect(function()
if ss and ss.Parent then ss.CanvasSize=UDim2.new(0,0,0,sll.AbsoluteContentSize.Y+10) end end) local function applyCol(col,norm,cn) CustomGlobeColor=col CustomGlobeHex=norm if cn and cn~="" then CustomGlobeName=cn elseif not CustomGlobeName or CustomGlobeName=="" then CustomGlobeName=norm end ps.BackgroundColor3=col asw.BackgroundColor3=col ahl.Text="ACTIVO: "..norm
anb.Text=CustomGlobeName hex.Text=norm refreshAllBillboardInnerColors() saveConfig() end local function rebuild() for _,ch in ipairs(ss:GetChildren()) do if ch:IsA("Frame") then ch:Destroy() end end for idx,entry in ipairs(SavedGlobeColors) do local col,norm=parseHexColor(entry.hex) if col and norm then local item=Instance.new("Frame") item.Size=UDim2.new(1,-8,0,56)
item.BackgroundColor3=Color3.fromRGB(20,20,26) item.LayoutOrder=idx item.Parent=ss Instance.new("UICorner",item).CornerRadius=UDim.new(0,10) local sw=Instance.new("Frame") sw.Size=UDim2.new(0,34,0,34) sw.Position=UDim2.new(0,10,0.5,-17) sw.BackgroundColor3=col sw.BorderSizePixel=0 sw.Parent=item Instance.new("UICorner",sw).CornerRadius=UDim.new(0,7)
local rb=Instance.new("TextBox") rb.Size=UDim2.new(1,-186,0,22) rb.Position=UDim2.new(0,52,0,7) rb.BackgroundColor3=Color3.fromRGB(12,12,18) rb.Text=entry.name or norm rb.TextColor3=Color3.fromRGB(255,255,255) rb.Font=Enum.Font.GothamBold rb.TextSize=11 rb.TextXAlignment=Enum.TextXAlignment.Left rb.ClearTextOnFocus=false rb.Parent=item Instance.new("UICorner",rb).CornerRadius=UDim.new(0,6)
Instance.new("UIPadding",rb).PaddingLeft=UDim.new(0,6) rb.FocusLost:Connect(function() local txt=rb.Text:gsub("^%s+",""):gsub("%s+$","") if txt=="" then txt=norm end rb.Text=txt SavedGlobeColors[idx].name=txt if CustomGlobeHex==norm then CustomGlobeName=txt anb.Text=txt end saveConfig() end) local ht=Instance.new("TextLabel") ht.Size=UDim2.new(1,-186,0,16)
ht.Position=UDim2.new(0,54,0,33) ht.BackgroundTransparency=1 ht.Text=norm ht.TextColor3=Color3.fromRGB(150,160,185) ht.Font=Enum.Font.GothamBold ht.TextSize=10 ht.TextXAlignment=Enum.TextXAlignment.Left ht.Parent=item local ub=Instance.new("TextButton") ub.Size=UDim2.new(0,54,0,26) ub.Position=UDim2.new(1,-126,0.5,-13) ub.BackgroundColor3=Color3.fromRGB(65,115,240)
ub.Text="APLICAR" ub.TextColor3=Color3.fromRGB(255,255,255) ub.Font=Enum.Font.GothamBlack ub.TextSize=9 ub.Parent=item Instance.new("UICorner",ub).CornerRadius=UDim.new(0,6) ub.MouseButton1Click:Connect(function() applyCol(col,norm,SavedGlobeColors[idx].name) end) local cpb=Instance.new("TextButton") cpb.Size=UDim2.new(0,42,0,26) cpb.Position=UDim2.new(1,-68,0.5,-13)
cpb.BackgroundColor3=Color3.fromRGB(36,38,52) cpb.Text="COPIAR" cpb.TextColor3=Color3.fromRGB(215,225,255) cpb.Font=Enum.Font.GothamBlack cpb.TextSize=9 cpb.Parent=item Instance.new("UICorner",cpb).CornerRadius=UDim.new(0,6) cpb.MouseButton1Click:Connect(function() if copyToClipboard then pcall(copyToClipboard,norm) end cpb.Text="OK" task.delay(1.0,function()
if cpb and cpb.Parent then cpb.Text="COPIAR" end end) end) local db=Instance.new("TextButton") db.Size=UDim2.new(0,18,0,26) db.Position=UDim2.new(1,-22,0.5,-13) db.BackgroundColor3=Color3.fromRGB(55,28,35) db.Text="×" db.TextColor3=Color3.fromRGB(255,130,130) db.Font=Enum.Font.GothamBold db.TextSize=13 db.Parent=item Instance.new("UICorner",db).CornerRadius=UDim.new(0,6)
db.MouseButton1Click:Connect(function() table.remove(SavedGlobeColors,idx) saveConfig() rebuild() end) end end end ap.MouseButton1Click:Connect(function() local raw=(hex.Text~="" and hex.Text) or "#B4C0CD" local col,norm=parseHexColor(raw) if col and norm then local cn=anb.Text:gsub("^%s+",""):gsub("%s+$","") if cn=="" or cn=="Color Personalizado" then
cn=norm end applyCol(col,norm,cn) ap.Text="APLICADO" task.delay(1.0,function() if ap and ap.Parent then ap.Text="APLICAR" end end) else ap.Text="HEX INVÁLIDO" task.delay(1.1,function() if ap and ap.Parent then ap.Text="APLICAR" end end) end end) sv.MouseButton1Click:Connect(function() local raw=(hex.Text~="" and hex.Text) or CustomGlobeHex or "#B4C0CD"
local col,norm=parseHexColor(raw) if col and norm then local nts=anb.Text:gsub("^%s+",""):gsub("%s+$","") if nts=="" or nts=="Color Personalizado" then nts=norm end table.insert(SavedGlobeColors,1,{hex=norm,name=nts}) saveConfig() rebuild() sv.Text="GUARDADO" task.delay(1.0,function() if sv and sv.Parent then sv.Text="+ GUARDAR EN LISTA" end end) end
end) rebuild() end


-- DANG IT - CLON REAL: ReplicatedStorage.Assets.VFX.The Magician.The Magician: Harbinger of Chaos.CloneEmit
-- Ese clon es el que hace el sonido. A ESE CLON se le pone el globo + la voiceline Dang it-.
-- No al jugador, no a un sonido suelto.
local function getCloneEmitTemplate()
 local ok, rs = pcall(function() return game:GetService("ReplicatedStorage") end) if not ok or not rs then return nil end
 local assets = rs:FindFirstChild("Assets") if not assets then return nil end
 local vfx = assets:FindFirstChild("VFX") if not vfx then return nil end
 local mag = vfx:FindFirstChild("The Magician") if not mag then return nil end
 -- El nombre tiene puntos y dos puntos: "The Magician: Harbinger of Chaos"
 local harb = mag:FindFirstChild("The Magician: Harbinger of Chaos") or mag:FindFirstChild("The Magician") if not harb then return nil end
 local cloneEmit = harb:FindFirstChild("CloneEmit") if not cloneEmit then return nil end
 return cloneEmit
end
local function isCloneEmitModel(obj)
 if not obj then return false end
 local n = tostring(obj.Name or "")
 if n=="CloneEmit" then return true end
 -- El clon cuando aparece en Workspace suele llamarse CloneEmit o contener Harbinger
 if n:find("Harbinger") and n:find("Chaos") then return true end
 local p = obj.Parent
 while p do if tostring(p.Name)=="CloneEmit" then return true end p=p.Parent end
 return false
end
local function onCloneEmitSound(cloneModel, snd)
 if not cloneModel then return end
 local d = EXTRA_ANIM_BY_ID[80517026186073] if not d then return end
 -- Evitar que se dispare 10 veces por el mismo clon: 1 vez cada 6s por clon
 local last = cloneModel:GetAttribute("DangItLast") or -999
 if tick()-last < 6 then return end
 cloneModel:SetAttribute("DangItLast", tick())
 -- Globo + voiceline ENCIMA DEL CLON, no del jugador
 playExtraVoiceline(d, cloneModel, nil, 1, false)
end
task.spawn(function()
 -- 1) Si el template mismo tiene un Sound y suena, es el clon
 local tmpl = getCloneEmitTemplate()
 if tmpl then
  for _, o in ipairs(tmpl:GetDescendants()) do if o:IsA("Sound") then o.Played:Connect(function() onCloneEmitSound(tmpl, o) end) end end
  tmpl.DescendantAdded:Connect(function(o) if o:IsA("Sound") then o.Played:Connect(function() onCloneEmitSound(tmpl, o) end) end end)
 end
 -- 2) Cuando el clon aparece en Workspace (es un clon, no el template), vigilar sus Sounds
 local function watchClone(obj)
  if not isCloneEmitModel(obj) then return end
  local model = obj
  -- Si obj es el Sound, subir al modelo clon
  if obj:IsA("Sound") then model = obj.Parent while model and not isCloneEmitModel(model) and model.Parent do model=model.Parent end end
  if not model then return end
  for _, o in ipairs(model:GetDescendants()) do if o:IsA("Sound") then o.Played:Connect(function() onCloneEmitSound(model, o) end) end end
  model.DescendantAdded:Connect(function(o) if o:IsA("Sound") then o.Played:Connect(function() onCloneEmitSound(model, o) end) end end)
  -- Tambien: si el clon aparece y ya tiene un Sound sonando / un atributo Emit, disparar una vez
  task.delay(0.05, function() for _, o in ipairs(model:GetDescendants()) do if o:IsA("Sound") and o.Playing then onCloneEmitSound(model, o) end end end)
 end
 for _, o in ipairs(Workspace:GetDescendants()) do watchClone(o) end
 Workspace.DescendantAdded:Connect(function(o) watchClone(o) end)
 -- 3) Respaldo: si el juego dispara el sonido 805... en cualquier Sound, tratarlo como clon si su padre es CloneEmit/Harbinger
 for _, o in ipairs(Workspace:GetDescendants()) do if o:IsA("Sound") then o.Played:Connect(function() local sid=tostring(o.SoundId or "") if sid:find("80517026186073") then local m=o.Parent while m and not isCloneEmitModel(m) and m.Parent do m=m.Parent end if m and isCloneEmitModel(m) then onCloneEmitSound(m, o) end end end) end end
 Workspace.DescendantAdded:Connect(function(o) if o:IsA("Sound") then o.Played:Connect(function() local sid=tostring(o.SoundId or "") if sid:find("80517026186073") then local m=o.Parent while m and not isCloneEmitModel(m) and m.Parent do m=m.Parent end if m and isCloneEmitModel(m) then onCloneEmitSound(m, o) end end end) end end)
end)

-- EDITOR PARA TODAS LAS VOICELINES (no solo Burn) + CONFIGURACIÓN con GUARDAR
do
 -- ===== CONFIGURACIÓN =====
 local cfg = tabPages["CONFIGURACIÓN"]
 local cfgTitle = Instance.new("TextLabel") cfgTitle.Size=UDim2.new(1,-24,0,26) cfgTitle.Position=UDim2.new(0,12,0,8) cfgTitle.BackgroundTransparency=1 cfgTitle.Text="CONFIGURACIÓN" cfgTitle.TextColor3=Color3.fromRGB(255,255,255) cfgTitle.Font=Enum.Font.GothamBlack cfgTitle.TextSize=16 cfgTitle.TextXAlignment=Enum.TextXAlignment.Left cfgTitle.Parent=cfg
 local cfgDesc = Instance.new("TextLabel") cfgDesc.Size=UDim2.new(1,-24,0,60) cfgDesc.Position=UDim2.new(0,12,0,38) cfgDesc.BackgroundTransparency=1 cfgDesc.Text="Todo lo que cambies en EDITOR y en BURN EDITOR se guarda solo cuando cierras la GUI. Si no se guardó, dale a GUARDAR CAMBIOS aquí." cfgDesc.TextColor3=Color3.fromRGB(165,175,200) cfgDesc.Font=Enum.Font.GothamSemibold
cfgDesc.TextSize=12 cfgDesc.TextWrapped=true cfgDesc.TextXAlignment=Enum.TextXAlignment.Left cfgDesc.Parent=cfg
 local saveBtn = Instance.new("TextButton") saveBtn.Size=UDim2.new(1,-24,0,44) saveBtn.Position=UDim2.new(0,12,0,106) saveBtn.BackgroundColor3=Color3.fromRGB(80,220,120) saveBtn.Text="GUARDAR CAMBIOS" saveBtn.TextColor3=Color3.fromRGB(10,20,10) saveBtn.Font=Enum.Font.GothamBlack saveBtn.TextSize=14 saveBtn.Parent=cfg Instance.new("UICorner",saveBtn).CornerRadius=UDim.new(0,10)
 saveBtn.MouseButton1Click:Connect(function() saveConfig() saveBtn.Text="GUARDADO ✓" task.delay(1.2, function() if saveBtn and saveBtn.Parent then saveBtn.Text="GUARDAR CAMBIOS" end end) end)
 local autoLbl = Instance.new("TextLabel") autoLbl.Size=UDim2.new(1,-24,0,40) autoLbl.Position=UDim2.new(0,12,0,160) autoLbl.BackgroundTransparency=1 autoLbl.Text="Auto-guardado: ON - Al cerrar la GUI con la X también se guarda todo." autoLbl.TextColor3=Color3.fromRGB(150,200,150) autoLbl.Font=Enum.Font.GothamBold autoLbl.TextSize=12 autoLbl.TextWrapped=true
autoLbl.TextXAlignment=Enum.TextXAlignment.Left autoLbl.Parent=cfg
 -- ===== EDITOR TODAS =====
 local edPage = tabPages["EDITOR"]
 local edOrder = 1
 local function addNumRow(parent, labelText, getVal, setVal, step, y)
  local row = Instance.new("Frame") row.Size=UDim2.new(1,-16,0,28) row.Position=UDim2.new(0,8,0,y) row.BackgroundColor3=Color3.fromRGB(14,14,20) row.Parent=parent Instance.new("UICorner",row).CornerRadius=UDim.new(0,6)
  local lb = Instance.new("TextLabel") lb.Size=UDim2.new(0,150,1,0) lb.Position=UDim2.new(0,8,0,0) lb.BackgroundTransparency=1 lb.Text=labelText lb.TextColor3=Color3.fromRGB(185,195,225) lb.Font=Enum.Font.GothamBold lb.TextSize=11 lb.TextXAlignment=Enum.TextXAlignment.Left lb.Parent=row
  local minus = Instance.new("TextButton") minus.Size=UDim2.new(0,30,0,22) minus.Position=UDim2.new(0,162,0,3) minus.BackgroundColor3=Color3.fromRGB(50,50,65) minus.Text="◀" minus.TextColor3=Color3.fromRGB(255,255,255) minus.Font=Enum.Font.GothamBlack minus.TextSize=12 minus.Parent=row Instance.new("UICorner",minus).CornerRadius=UDim.new(0,5)
  local valBox = Instance.new("TextBox") valBox.Size=UDim2.new(0,70,0,22) valBox.Position=UDim2.new(0,196,0,3) valBox.BackgroundColor3=Color3.fromRGB(10,10,14) valBox.Text=fmt1(getVal()) valBox.TextColor3=Color3.fromRGB(255,255,255) valBox.Font=Enum.Font.GothamBold valBox.TextSize=12 valBox.ClearTextOnFocus=false valBox.Parent=row Instance.new("UICorner",valBox).CornerRadius=UDim.new(0,5)
  local plus = Instance.new("TextButton") plus.Size=UDim2.new(0,30,0,22) plus.Position=UDim2.new(0,270,0,3) plus.BackgroundColor3=Color3.fromRGB(50,50,65) plus.Text="▶" plus.TextColor3=Color3.fromRGB(255,255,255) plus.Font=Enum.Font.GothamBlack plus.TextSize=12 plus.Parent=row Instance.new("UICorner",plus).CornerRadius=UDim.new(0,5)
  local function apply(n) n = round1(math.max(0, n)) setVal(n) valBox.Text=fmt1(n) saveConfig() end
  minus.MouseButton1Click:Connect(function() apply((tonumber(valBox.Text) or 0) - step) end)
  plus.MouseButton1Click:Connect(function() apply((tonumber(valBox.Text) or 0) + step) end)
  valBox.FocusLost:Connect(function() local n=tonumber(valBox.Text) if n then apply(n) else valBox.Text=fmt1(getVal()) end end)
  return row
 end
 for _, d in ipairs(EXTRA_ANIM_DATA) do
  if not d.hidden then
   for clipIdx=1, #d.files do
    local q = getEffectiveQuoteSpec(d, clipIdx)
    local key = tostring(d.id).."_"..tostring(clipIdx)
    local card = Instance.new("Frame") card.Size=UDim2.new(1,-10,0,290) card.BackgroundColor3=Color3.fromRGB(20,20,26) card.LayoutOrder=edOrder card.Parent=edPage Instance.new("UICorner",card).CornerRadius=UDim.new(0,12)
    local cs = Instance.new("UIStroke",card) cs.Color=Color3.fromRGB(40,40,50) cs.Thickness=1
    edOrder = edOrder + 1
    local titleLbl = Instance.new("TextLabel") titleLbl.Size=UDim2.new(1,-110,0,22) titleLbl.Position=UDim2.new(0,12,0,8) titleLbl.BackgroundTransparency=1 titleLbl.Text=d.name.."  |  Clip "..clipIdx.."  |  Anim "..tostring(d.id) titleLbl.TextColor3=Color3.fromRGB(255,255,255) titleLbl.Font=Enum.Font.GothamBold titleLbl.TextSize=12 titleLbl.TextXAlignment=Enum.TextXAlignment.Left
titleLbl.TextTruncate=Enum.TextTruncate.AtEnd titleLbl.Parent=card
    local testBtn = Instance.new("TextButton") testBtn.Size=UDim2.new(0,84,0,24) testBtn.Position=UDim2.new(1,-96,0,7) testBtn.BackgroundColor3=Color3.fromRGB(65,115,240) testBtn.Text="TEST ▶" testBtn.TextColor3=Color3.fromRGB(255,255,255) testBtn.Font=Enum.Font.GothamBlack testBtn.TextSize=11 testBtn.Parent=card Instance.new("UICorner",testBtn).CornerRadius=UDim.new(0,7)
    testBtn.MouseButton1Click:Connect(function() playExtraVoiceline(d, player.Character, nil, clipIdx, true) end)
    local function mkTextBox(labelText, y, initVal, onChange)
     local lb = Instance.new("TextLabel") lb.Size=UDim2.new(1,-16,0,16) lb.Position=UDim2.new(0,8,0,y) lb.BackgroundTransparency=1 lb.Text=labelText lb.TextColor3=Color3.fromRGB(150,160,185) lb.Font=Enum.Font.GothamBold lb.TextSize=10 lb.TextXAlignment=Enum.TextXAlignment.Left lb.Parent=card
     local tb = Instance.new("TextBox") tb.Size=UDim2.new(1,-16,0,24) tb.Position=UDim2.new(0,8,0,y+16) tb.BackgroundColor3=Color3.fromRGB(12,12,18) tb.Text=tostring(initVal or "") tb.TextColor3=Color3.fromRGB(255,255,255) tb.Font=Enum.Font.GothamSemibold tb.TextSize=12 tb.TextXAlignment=Enum.TextXAlignment.Left tb.ClearTextOnFocus=false tb.Parent=card
Instance.new("UICorner",tb).CornerRadius=UDim.new(0,6) Instance.new("UIPadding",tb).PaddingLeft=UDim.new(0,6)
     tb.FocusLost:Connect(function() onChange(tb.Text) saveConfig() end) return tb
    end
    local function setQuoteField(field, val)
     local cur = CustomQuoteEdits[key] or {}
     -- copiar base si es primera vez
     if not CustomQuoteEdits[key] then CustomQuoteEdits[key] = {t1=q.t1, start=q.start, split=q.split, t2=q.t2, split2=q.split2, t3=q.t3, audioDelay=q.audioDelay} cur = CustomQuoteEdits[key] end
     cur[field]=val saveConfig()
    end
    local function getQuoteField(field, def) local cur = CustomQuoteEdits[key] if cur and cur[field]~=nil then return cur[field] end return def end
    mkTextBox("Texto 1 - Globo (1 palabra o 2, lo que escribas)", 36, q.t1, function(v) setQuoteField("t1", v) end)
    mkTextBox("Texto 2 - Globo (si quieres otro texto despues, si no dejalo vacio)", 78, q.t2, function(v) setQuoteField("t2", v) end)
    mkTextBox("Texto 3 - Globo (otro texto mas, como otro Burn, si no dejalo vacio)", 120, q.t3, function(v) setQuoteField("t3", v) end)
    -- Flechas para tiempos
    addNumRow(card, "Empieza en (seg)", function() return getQuoteField("start", q.start) end, function(n) setQuoteField("start", n) end, 0.1, 164)
    addNumRow(card, "Texto 1 -> Texto 2 (seg)", function() return getQuoteField("split", q.split) end, function(n) setQuoteField("split", n) end, 0.1, 194)
    addNumRow(card, "Texto 2 -> Texto 3 (seg)", function() return getQuoteField("split2", q.split2) end, function(n) setQuoteField("split2", n) end, 0.1, 224)
    addNumRow(card, "Retraso del audio (seg)", function() return getQuoteField("audioDelay", q.audioDelay) end, function(n) setQuoteField("audioDelay", n) end, 0.1, 254)
   end
  end
 end
end


-- BURN EDITOR CONTENIDO V16 (la pestaña estaba vacia, aqui se llena)
do
 local page=tabPages["BURN EDITOR"] if page then
  local function mkRow(key,y,labelTxt,step)
   local lb=Instance.new("TextLabel") lb.Size=UDim2.new(1,-24,0,16) lb.Position=UDim2.new(0,12,0,y) lb.BackgroundTransparency=1 lb.Text=labelTxt lb.TextColor3=Color3.fromRGB(185,195,220) lb.Font=Enum.Font.GothamBold lb.TextSize=11 lb.TextXAlignment=Enum.TextXAlignment.Left lb.Parent=page
   local row=Instance.new("Frame") row.Size=UDim2.new(1,-24,0,28) row.Position=UDim2.new(0,12,0,y+16) row.BackgroundColor3=Color3.fromRGB(12,12,18) row.Parent=page Instance.new("UICorner",row).CornerRadius=UDim.new(0,6)
   local minus=Instance.new("TextButton") minus.Size=UDim2.new(0,40,0,22) minus.Position=UDim2.new(0,4,0,3) minus.BackgroundColor3=Color3.fromRGB(50,50,65) minus.Text="◀" minus.TextColor3=Color3.fromRGB(255,255,255) minus.Font=Enum.Font.GothamBlack minus.TextSize=12 minus.Parent=row Instance.new("UICorner",minus).CornerRadius=UDim.new(0,5)
   local box=Instance.new("TextBox") box.Size=UDim2.new(1,-92,0,22) box.Position=UDim2.new(0,48,0,3) box.BackgroundColor3=Color3.fromRGB(10,10,14) box.Text=fmt1(BurnConfig[key]) box.TextColor3=Color3.fromRGB(255,255,255) box.Font=Enum.Font.GothamBold box.TextSize=12 box.ClearTextOnFocus=false box.Parent=row Instance.new("UICorner",box).CornerRadius=UDim.new(0,5)
   local plus=Instance.new("TextButton") plus.Size=UDim2.new(0,40,0,22) plus.Position=UDim2.new(1,-44,0,3) plus.BackgroundColor3=Color3.fromRGB(50,50,65) plus.Text="▶" plus.TextColor3=Color3.fromRGB(255,255,255) plus.Font=Enum.Font.GothamBlack plus.TextSize=12 plus.Parent=row Instance.new("UICorner",plus).CornerRadius=UDim.new(0,5)
   local function apply(n) n=round1(n) if key=="count" or key=="shakeTimes" then n=math.max(1,math.floor(n+0.5)) box.Text=tostring(n) else box.Text=fmt1(n) end BurnConfig[key]=n saveConfig() end
   minus.MouseButton1Click:Connect(function() apply((tonumber(box.Text) or 0)-step) end) plus.MouseButton1Click:Connect(function() apply((tonumber(box.Text) or 0)+step) end) box.FocusLost:Connect(function() local n=tonumber(box.Text) if n then apply(n) else box.Text=fmt1(BurnConfig[key]) end end)
  end
  local t=Instance.new("TextLabel") t.Size=UDim2.new(1,-24,0,20) t.Position=UDim2.new(0,12,0,4) t.BackgroundTransparency=1 t.Text="BURN EDITOR - TEMPORAL" t.TextColor3=Color3.fromRGB(255,255,255) t.Font=Enum.Font.GothamBlack t.TextSize=13 t.TextXAlignment=Enum.TextXAlignment.Left t.Parent=page
  mkRow("count",28,"Cuantos Burn seguidos",1) mkRow("appearDelay",72,"Cada cuando aparece cada Burn (seg)",0.1) mkRow("jumpTime",116,"Tiempo del salto hacia adelante (seg)",0.1) mkRow("jumpForward",160,"Cuanto salta hacia ADELANTE",0.01) mkRow("jumpHeight",204,"Cuanto salta hacia ARRIBA",0.01) mkRow("pulseScale",248,"Cuanto PALPITA / crece (1.35 = mas grande)",0.05)
mkRow("flipAmount",292,"Cuanto se VOLTEA / gira (grados, ej 18)",1) mkRow("shakeAmount",336,"Cuanto SHAKE a los lados",0.01) mkRow("shakeTimes",380,"Cuantas veces shake por cada Burn",1) mkRow("holdTime",424,"Cuanto se queda antes de quitarse (seg)",0.1) mkRow("gapTime",468,"Pausa entre Burn y Burn (seg)",0.1) local burnTest=Instance.new("TextButton")
burnTest.Size=UDim2.new(1,-24,0,32) burnTest.Position=UDim2.new(0,12,0,512) burnTest.BackgroundColor3=Color3.fromRGB(65,115,240) burnTest.Text="TEST BURN  -  probar Burn sin hacer la anim" burnTest.TextColor3=Color3.fromRGB(255,255,255) burnTest.Font=Enum.Font.GothamBlack burnTest.TextSize=12 burnTest.Parent=page Instance.new("UICorner",burnTest).CornerRadius=UDim.new(0,8)
burnTest.MouseButton1Click:Connect(function() local d=nil for _,dd in ipairs(EXTRA_ANIM_DATA) do if dd.id==80634630789945 then d=dd break end end if d then playExtraVoiceline(d,player.Character,nil,2,true) else warn("[Voicelines] No se encontro Burn") end end)
 end
end
-- PASOS: editor secuencial para TODAS las voicelines, con boton + y flechas sin ceros
do
 local edPage=tabPages["PASOS"] local orderN=1
 for _, d in ipairs(EXTRA_ANIM_DATA) do if not d.hidden then for clipIdx=1,#d.files do
  local q=getEffectiveQuoteSpec(d, clipIdx) local key=tostring(d.id).."_"..tostring(clipIdx)
  if not CustomStepsEdits[key] then local ds={} if q.t1~="" then table.insert(ds,{text=q.t1,wait=round1(q.split or 0)}) end if q.t2~="" then table.insert(ds,{text=q.t2,wait=round1(q.split2 or 0)}) end if q.t3~="" then table.insert(ds,{text=q.t3,wait=0}) end if #ds==0 then ds={{text="Texto",wait=0}} end CustomStepsEdits[key]=ds end
  local steps=CustomStepsEdits[key]
  local card=Instance.new("Frame") card.Size=UDim2.new(1,-10,0,110+#steps*56) card.BackgroundColor3=Color3.fromRGB(20,20,26) card.LayoutOrder=orderN card.Parent=edPage Instance.new("UICorner",card).CornerRadius=UDim.new(0,12) orderN=orderN+1
  local titleLbl=Instance.new("TextLabel") titleLbl.Size=UDim2.new(1,-110,0,22) titleLbl.Position=UDim2.new(0,12,0,8) titleLbl.BackgroundTransparency=1 titleLbl.Text=d.name.." | Clip "..clipIdx titleLbl.TextColor3=Color3.fromRGB(255,255,255) titleLbl.Font=Enum.Font.GothamBold titleLbl.TextSize=12 titleLbl.TextXAlignment=Enum.TextXAlignment.Left titleLbl.Parent=card
  local testBtn=Instance.new("TextButton") testBtn.Size=UDim2.new(0,84,0,24) testBtn.Position=UDim2.new(1,-96,0,7) testBtn.BackgroundColor3=Color3.fromRGB(65,115,240) testBtn.Text="TEST ▶" testBtn.TextColor3=Color3.fromRGB(255,255,255) testBtn.Font=Enum.Font.GothamBlack testBtn.TextSize=11 testBtn.Parent=card Instance.new("UICorner",testBtn).CornerRadius=UDim.new(0,7)
testBtn.MouseButton1Click:Connect(function() playExtraVoiceline(d, player.Character, nil, clipIdx, true) end)
  local hint=Instance.new("TextLabel") hint.Size=UDim2.new(1,-16,0,16) hint.Position=UDim2.new(0,8,0,32) hint.BackgroundTransparency=1 hint.Text="Ej: I (2.0s) -> can do (1.0s) -> better  |  Muestra el paso, espera ese tiempo, muestra el siguiente." hint.TextColor3=Color3.fromRGB(150,160,185) hint.Font=Enum.Font.GothamBold hint.TextSize=10 hint.TextXAlignment=Enum.TextXAlignment.Left
hint.Parent=card
  local juntarBtn=Instance.new("TextButton") juntarBtn.Size=UDim2.new(1,-16,0,26) juntarBtn.Position=UDim2.new(0,8,0,50) juntarBtn.BackgroundColor3=(CustomStepsAccum[key] and Color3.fromRGB(80,200,90) or Color3.fromRGB(70,70,85)) juntarBtn.Text=(CustomStepsAccum[key] and "JUNTAR: ON  -  I -> I can -> I can do better  (dale para apagar)" or "JUNTAR: OFF  -  I -> can -> better  (dale para juntar)")
juntarBtn.TextColor3=Color3.fromRGB(255,255,255) juntarBtn.Font=Enum.Font.GothamBlack juntarBtn.TextSize=11 juntarBtn.Parent=card Instance.new("UICorner",juntarBtn).CornerRadius=UDim.new(0,7)
  juntarBtn.MouseButton1Click:Connect(function() CustomStepsAccum[key]=not CustomStepsAccum[key] saveConfig() juntarBtn.BackgroundColor3=(CustomStepsAccum[key] and Color3.fromRGB(80,200,90) or Color3.fromRGB(70,70,85)) juntarBtn.Text=(CustomStepsAccum[key] and "JUNTAR: ON  -  I -> I can -> I can do better  (dale para apagar)" or "JUNTAR: OFF  -  I -> can -> better  (dale para juntar)")
end)
  -- FIX: mover los pasos 2px abajo porque ahora hay boton JUNTAR (los pasos empiezan en y=52, los subimos a 82)
  local rows={}
  local function rebuild()
   for _,r in ipairs(rows) do if r then r:Destroy() end end rows={}
   steps=CustomStepsEdits[key]
   for si,st in ipairs(steps) do
    local y=82+(si-1)*56
    local row=Instance.new("Frame") row.Size=UDim2.new(1,-16,0,52) row.Position=UDim2.new(0,8,0,y) row.BackgroundColor3=Color3.fromRGB(14,14,20) row.Parent=card Instance.new("UICorner",row).CornerRadius=UDim.new(0,6) table.insert(rows,row)
    local lbl=Instance.new("TextLabel") lbl.Size=UDim2.new(0,58,0,20) lbl.Position=UDim2.new(0,6,0,4) lbl.BackgroundTransparency=1 lbl.Text="Paso "..si lbl.TextColor3=Color3.fromRGB(180,190,220) lbl.Font=Enum.Font.GothamBold lbl.TextSize=11 lbl.TextXAlignment=Enum.TextXAlignment.Left lbl.Parent=row
    local tb=Instance.new("TextBox") tb.Size=UDim2.new(1,-80,0,24) tb.Position=UDim2.new(0,66,0,2) tb.BackgroundColor3=Color3.fromRGB(12,12,18) tb.Text=tostring(st.text or "") tb.TextColor3=Color3.fromRGB(255,255,255) tb.Font=Enum.Font.GothamSemibold tb.TextSize=12 tb.TextXAlignment=Enum.TextXAlignment.Left tb.ClearTextOnFocus=false tb.Parent=row Instance.new("UICorner",tb).CornerRadius=UDim.new(0,6)
Instance.new("UIPadding",tb).PaddingLeft=UDim.new(0,6)
    tb.FocusLost:Connect(function() st.text=tb.Text saveConfig() end)
    local minus=Instance.new("TextButton") minus.Size=UDim2.new(0,28,0,20) minus.Position=UDim2.new(0,6,0,28) minus.BackgroundColor3=Color3.fromRGB(50,50,65) minus.Text="◀" minus.TextColor3=Color3.fromRGB(255,255,255) minus.Font=Enum.Font.GothamBlack minus.TextSize=11 minus.Parent=row Instance.new("UICorner",minus).CornerRadius=UDim.new(0,5)
    local wbox=Instance.new("TextBox") wbox.Size=UDim2.new(0,60,0,20) wbox.Position=UDim2.new(0,38,0,28) wbox.BackgroundColor3=Color3.fromRGB(10,10,14) wbox.Text=fmt1(st.wait) wbox.TextColor3=Color3.fromRGB(255,255,255) wbox.Font=Enum.Font.GothamBold wbox.TextSize=11 wbox.ClearTextOnFocus=false wbox.Parent=row Instance.new("UICorner",wbox).CornerRadius=UDim.new(0,5)
    local plus=Instance.new("TextButton") plus.Size=UDim2.new(0,28,0,20) plus.Position=UDim2.new(0,102,0,28) plus.BackgroundColor3=Color3.fromRGB(50,50,65) plus.Text="▶" plus.TextColor3=Color3.fromRGB(255,255,255) plus.Font=Enum.Font.GothamBlack plus.TextSize=11 plus.Parent=row Instance.new("UICorner",plus).CornerRadius=UDim.new(0,5)
    local wlbl=Instance.new("TextLabel") wlbl.Size=UDim2.new(0,180,0,20) wlbl.Position=UDim2.new(0,136,0,28) wlbl.BackgroundTransparency=1 wlbl.Text="seg de espera DESPUES de este paso" wlbl.TextColor3=Color3.fromRGB(140,150,180) wlbl.Font=Enum.Font.GothamBold wlbl.TextSize=10 wlbl.TextXAlignment=Enum.TextXAlignment.Left wlbl.Parent=row
    local function applyW(n) n=round1(math.max(0,n)) st.wait=n wbox.Text=fmt1(n) saveConfig() end
    minus.MouseButton1Click:Connect(function() applyW((tonumber(wbox.Text) or 0)-0.1) end) plus.MouseButton1Click:Connect(function() applyW((tonumber(wbox.Text) or 0)+0.1) end) wbox.FocusLost:Connect(function() local n=tonumber(wbox.Text) if n then applyW(n) else wbox.Text=fmt1(st.wait) end end)
    if si>1 then local del=Instance.new("TextButton") del.Size=UDim2.new(0,24,0,20) del.Position=UDim2.new(1,-30,0,4) del.BackgroundColor3=Color3.fromRGB(160,40,40) del.Text="X" del.TextColor3=Color3.fromRGB(255,255,255) del.Font=Enum.Font.GothamBlack del.TextSize=11 del.Parent=row Instance.new("UICorner",del).CornerRadius=UDim.new(0,5) del.MouseButton1Click:Connect(function()
table.remove(steps,si) saveConfig() card.Size=UDim2.new(1,-10,0,110+#steps*56) rebuild() end) end
   end
   local addY=82+#steps*56
   local addBtn=Instance.new("TextButton") addBtn.Size=UDim2.new(1,-16,0,30) addBtn.Position=UDim2.new(0,8,0,addY) addBtn.BackgroundColor3=Color3.fromRGB(80,180,90) addBtn.Text="+  AÑADIR MAS TEXTO" addBtn.TextColor3=Color3.fromRGB(255,255,255) addBtn.Font=Enum.Font.GothamBlack addBtn.TextSize=12 addBtn.Parent=card Instance.new("UICorner",addBtn).CornerRadius=UDim.new(0,8)
table.insert(rows,addBtn)
   addBtn.MouseButton1Click:Connect(function() table.insert(steps,{text="Nuevo texto",wait=1.0}) saveConfig() card.Size=UDim2.new(1,-10,0,110+#steps*56) rebuild() end)
  end
  rebuild()
 end end end
end



-- FIX CANVAS V17: que las listas crezcan solas cuando agregas pasos, si no el paso nuevo no se ve
for _, pn in ipairs({"PASOS","EDITOR","BURN EDITOR"}) do local okPg, pg = pcall(function() return tabPages[pn] end) if okPg and pg and type(pg.IsA)=="function" and pg:IsA("ScrollingFrame") then pg.AutomaticCanvasSize=Enum.AutomaticSize.Y pg.CanvasSize=UDim2.new(0,0,0,0) end end

selectTab("CHILD")
task.spawn(function() local done={} for _,d in ipairs(EXTRA_ANIM_DATA) do for idx,file in ipairs(d.files) do if file~="" and not tonumber(file) and not done[file] then done[file]=true getAudioSource(file,"extra_"..d.id.."_"..idx,"url") end end end end)
local function monitorCharacter(char) if not char then return end task.spawn(function() local hum=char:WaitForChild("Humanoid",10) if not hum then return end local an=hum:WaitForChild("Animator",10) if not an then return end an.AnimationPlayed:Connect(function(track) if not VoicelinesActivas then return end local ao=track.Animation if not ao then return
end local s=string.match(tostring(ao.AnimationId),"%d+") if not s then return end local n=tonumber(s) if n and EXTRA_ANIM_BY_ID[n] then playExtraVoiceline(EXTRA_ANIM_BY_ID[n],char,track) end end) end) end
local monitored=setmetatable({},{__mode="k"}) local function tryMonitor(char) if not char or monitored[char] then return end if char:FindFirstChildOfClass("Humanoid") then monitored[char]=true monitorCharacter(char) end end
if player.Character then tryMonitor(player.Character) end player.CharacterAdded:Connect(function(c) task.wait(0.15) tryMonitor(c) end) for _,p in ipairs(Players:GetPlayers()) do if p.Character then tryMonitor(p.Character) end p.CharacterAdded:Connect(function(c) task.wait(0.15) tryMonitor(c) end) end Players.PlayerAdded:Connect(function(p) p.CharacterAdded:Connect(function(c)
task.wait(0.15) tryMonitor(c) end) end) Workspace.DescendantAdded:Connect(function(o) if o:IsA("Humanoid") and o.Parent and o.Parent:IsA("Model") then tryMonitor(o.Parent) end end)
