--[[
Huss WindUI v0.2.0-dev | 2026-12-11
Maintained fork: https://github.com/h4chub/WindUI
Original WindUI by Footagesus (Footages, .ftgs, oftgs).
Copyright (c) 2026 Footages. MIT License; see LICENSE.
Huss modifications: components, motion, cleanup, typography and themes.
This development release has not received visual or interaction approval.
]]

type ConfigType__DARKLUA_TYPE_a={
Object:Instance,
Camera:Instance?,
Interactive:boolean?,
Height:number?,
Focused:boolean,

Window:any,
WindUI:any,
Tab:any,
Parent:Instance,
}local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()

local b

local c={
New=nil,
Init=nil,
Shapes={
Circle={
Image="rbxassetid://111665032676235",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleOutline={
Image="rbxassetid://108556680453287",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleGlass={
Image="rbxassetid://95600044758841",
Rect=Rect.new(512,512,512,512),
Radius=512,
},



SquircleH={
Image="rbxassetid://125083578015333",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHOutline={
Image="rbxassetid://107043713170567",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHGlass={
Image="rbxassetid://84819521201001",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
["SquircleH-TL-TR"]={
Image="rbxassetid://90680657206619",
Rect=Rect.new(807,512,807,512),
Radius=325,
AutoChange=false,
},
["SquircleH-BL-BR"]={
Image="rbxassetid://99216342056719",
Rect=Rect.new(0,512,0,512),
Radius=325,
AutoChange=false,
},

SquircleV={
Image="rbxassetid://124965260437653",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVOutline={
Image="rbxassetid://88808835404198",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVGlass={
Image="rbxassetid://124982801466667",
Rect=Rect.new(325,512,325,512),
Radius=325,
},

Squircle={
Image="rbxassetid://89641024074289",
Rect=Rect.new(460,460,460,460),
Radius=310,
},
SquircleOutline={
Image="rbxassetid://74029063732681",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
SquircleGlass={
Image="rbxassetid://131126436897551",
Rect=Rect.new(512,512,512,512),
Radius=310,
},

["Squircle-TL-TR"]={
Image="rbxassetid://75712142040725",
Rect=Rect.new(512,512,512,512),
Radius=310,
AutoChange=false,
},
["Squircle-BL-BR"]={
Image="rbxassetid://83676684425544",
Rect=Rect.new(512,0,512,0),
Radius=310,
AutoChange=false,
},Square=
{
Image="rbxassetid://82909646051652",
Rect=Rect.new(512,512,512,512),
Radius=512,
AutoChange=false,
},
},
}

function c.Init(d,e)
b=e
return d.New
end

function c.New(d,e,f,g,h,i,j)
local k={
Radius=e or 0,
Type=f or"Circle",
GetRadius=nil,
GetType=nil,
SetRadius=nil,
SetType=nil,
}

local l={
["Glass-0.7"]="SquircleGlass",
["Glass-1"]="SquircleGlass",
["Glass-1.4"]="SquircleGlass",
["Squircle-Outline"]="SquircleOutline",
}

local function GetShape(m)
return c.Shapes[l[m]or m]or c.Shapes.Circle
end

local m=b.New(i and"ImageButton"or"ImageLabel",{
Image="",
ScaleType=j~=false and"Slice"or nil,
SliceCenter=k.Type~="Squircle"and Rect.new(512,512,512,512)or nil,
SliceScale=1,
ThemeTag=g and g.ThemeTag or nil,
BackgroundTransparency=1,
},h)

for n,o in next,g do
if not table.find({"ThemeTag"},n)then
m[n]=o
end
end

function k.SetRadius(n,o)
k.Radius=o
m.SliceScale=math.max(o/GetShape(k.Type).Radius,0.0001)
return k
end

function k.SetType(n,o)
k.Type=o
local p=GetShape(o)
m.Image=p.Image
m.SliceCenter=p.Rect
k:SetRadius(k.Radius)
return k
end

function k.GetRadius(n)
return k.Radius
end

function k.GetType(n)
return k.Type
end

k:SetRadius(e)
k:SetType(f)

b.AddSignal(m:GetPropertyChangedSignal"AbsoluteSize",function()
local n=GetShape(k.Type)
if n.AutoChange==false then
return
end

if string.find(k.Type,"Squircle")then
local o=string.find(k.Type,"Glass")and"Glass"or nil
local p=string.find(k.Type,"Outline")and"Outline"or nil

local q=math.round(m.AbsoluteSize.X/b.UIScale)
local r=math.round(m.AbsoluteSize.Y/b.UIScale)

local s=k.Radius~=0 and k.Radius or math.min(q,r)/2
local t=c.Shapes.Squircle.Radius/1024
local u=s/math.min(q,r)

local v

if q>r then
if u>=t then
v="SquircleH"..(p or o or"")
else
v="Squircle"..(p or o or"")
end
elseif q<r then
if u>=t then
v="SquircleV"..(p or o or"")
else
v="Squircle"..(p or o or"")
end
else
if u>=t then
v="Circle"..(p or o or"")
else
v="Squircle"..(p or o or"")
end
end

if v~=k:GetType()then
k:SetType(v)
end
end
end)

return m,k
end

return c end function a.b()



return{
["a-arrow-down"]="rbxassetid://92867583610071",
["a-arrow-up"]="rbxassetid://132318504999733",
["a-large-small"]="rbxassetid://111491496660216",accessibility=
"rbxassetid://114029945302017",activity=
"rbxassetid://94212016861936",
["air-vent"]="rbxassetid://81517226012329",airplay=
"rbxassetid://115020759309179",
["alarm-clock-check"]="rbxassetid://76437352099157",
["alarm-clock-minus"]="rbxassetid://77364179863205",
["alarm-clock-off"]="rbxassetid://97904885874823",
["alarm-clock-plus"]="rbxassetid://80468822979214",
["alarm-clock"]="rbxassetid://126259032907535",
["alarm-smoke"]="rbxassetid://96965448419685",album=
"rbxassetid://127358331163602",
["align-center-horizontal"]="rbxassetid://81570549209434",
["align-center-vertical"]="rbxassetid://118470463752466",
["align-end-horizontal"]="rbxassetid://139502909745427",
["align-end-vertical"]="rbxassetid://96528869059554",
["align-horizontal-distribute-center"]="rbxassetid://97220086126656",
["align-horizontal-distribute-end"]="rbxassetid://106128590702022",
["align-horizontal-distribute-start"]="rbxassetid://76074660002997",
["align-horizontal-justify-center"]="rbxassetid://75732302772427",
["align-horizontal-justify-end"]="rbxassetid://129167626402283",
["align-horizontal-justify-start"]="rbxassetid://130161830325281",
["align-horizontal-space-around"]="rbxassetid://91646106782950",
["align-horizontal-space-between"]="rbxassetid://103886093046990",
["align-start-horizontal"]="rbxassetid://125674804697729",
["align-start-vertical"]="rbxassetid://105020230154823",
["align-vertical-distribute-center"]="rbxassetid://93791183635525",
["align-vertical-distribute-end"]="rbxassetid://139354223511433",
["align-vertical-distribute-start"]="rbxassetid://74961997822126",
["align-vertical-justify-center"]="rbxassetid://134754696166569",
["align-vertical-justify-end"]="rbxassetid://92569381441969",
["align-vertical-justify-start"]="rbxassetid://99692844572718",
["align-vertical-space-around"]="rbxassetid://96206012459190",
["align-vertical-space-between"]="rbxassetid://124998077349706",ambulance=
"rbxassetid://78599995190651",ampersand=
"rbxassetid://75272915739209",ampersands=
"rbxassetid://126947193455996",amphora=
"rbxassetid://137370389604364",anchor=
"rbxassetid://92181172123618",angry=
"rbxassetid://74237056000103",annoyed=
"rbxassetid://80064369052011",antenna=
"rbxassetid://99628923540956",anvil=
"rbxassetid://100203029845919",aperture=
"rbxassetid://83396154449972",
["app-window-mac"]="rbxassetid://79587216113811",
["app-window"]="rbxassetid://93142176757189",apple=
"rbxassetid://104349242902442",
["archive-restore"]="rbxassetid://78956681942188",
["archive-x"]="rbxassetid://75830115088395",archive=
"rbxassetid://122180020814574",armchair=
"rbxassetid://105384358373973",
["arrow-big-down-dash"]="rbxassetid://137987229582002",
["arrow-big-down"]="rbxassetid://81081164158885",
["arrow-big-left-dash"]="rbxassetid://97827621354677",
["arrow-big-left"]="rbxassetid://85973092492641",
["arrow-big-right-dash"]="rbxassetid://117825834972403",
["arrow-big-right"]="rbxassetid://82960676755590",
["arrow-big-up-dash"]="rbxassetid://99260194327483",
["arrow-big-up"]="rbxassetid://93136954756149",
["arrow-down-0-1"]="rbxassetid://120961896217875",
["arrow-down-1-0"]="rbxassetid://93474255891850",
["arrow-down-a-z"]="rbxassetid://99554596207900",
["arrow-down-from-line"]="rbxassetid://132045845807798",
["arrow-down-left"]="rbxassetid://102899325237364",
["arrow-down-narrow-wide"]="rbxassetid://129105261655061",
["arrow-down-right"]="rbxassetid://123109928624974",
["arrow-down-to-dot"]="rbxassetid://101675355931221",
["arrow-down-to-line"]="rbxassetid://87050478931254",
["arrow-down-up"]="rbxassetid://85780258549577",
["arrow-down-wide-narrow"]="rbxassetid://88461733425991",
["arrow-down-z-a"]="rbxassetid://76115279362232",
["arrow-down"]="rbxassetid://98764963621439",
["arrow-left-from-line"]="rbxassetid://87857914437603",
["arrow-left-right"]="rbxassetid://131324733048447",
["arrow-left-to-line"]="rbxassetid://118645136026970",
["arrow-left"]="rbxassetid://102531941843733",
["arrow-right-from-line"]="rbxassetid://74073639809355",
["arrow-right-left"]="rbxassetid://77015754304300",
["arrow-right-to-line"]="rbxassetid://78632510329852",
["arrow-right"]="rbxassetid://113692007244654",
["arrow-up-0-1"]="rbxassetid://105257823943016",
["arrow-up-1-0"]="rbxassetid://134175521693798",
["arrow-up-a-z"]="rbxassetid://77763416595160",
["arrow-up-down"]="rbxassetid://81019887641527",
["arrow-up-from-dot"]="rbxassetid://124408496673275",
["arrow-up-from-line"]="rbxassetid://95777664626453",
["arrow-up-left"]="rbxassetid://123490598231261",
["arrow-up-narrow-wide"]="rbxassetid://73006024672636",
["arrow-up-right"]="rbxassetid://129280608535523",
["arrow-up-to-line"]="rbxassetid://108818207813537",
["arrow-up-wide-narrow"]="rbxassetid://87437426951568",
["arrow-up-z-a"]="rbxassetid://107546173611884",
["arrow-up"]="rbxassetid://89282378235317",
["arrows-up-from-line"]="rbxassetid://133710016938621",asterisk=
"rbxassetid://88552752106723",
["at-sign"]="rbxassetid://79059152889146",atom=
"rbxassetid://73167696981648",
["audio-lines"]="rbxassetid://70930641819242",
["audio-waveform"]="rbxassetid://86462036665209",award=
"rbxassetid://132740088158419",axe=
"rbxassetid://132405197863294",
["axis-3d"]="rbxassetid://122438676546804",baby=
"rbxassetid://93472926933440",backpack=
"rbxassetid://140420225386018",
["badge-alert"]="rbxassetid://101829200081951",
["badge-cent"]="rbxassetid://133345018873154",
["badge-check"]="rbxassetid://76078495178149",
["badge-dollar-sign"]="rbxassetid://127139803581141",
["badge-euro"]="rbxassetid://120016477674659",
["badge-indian-rupee"]="rbxassetid://75659682309981",
["badge-info"]="rbxassetid://131995373201472",
["badge-japanese-yen"]="rbxassetid://99081574588615",
["badge-minus"]="rbxassetid://140321561183881",
["badge-percent"]="rbxassetid://121359224294885",
["badge-plus"]="rbxassetid://100325578561866",
["badge-pound-sterling"]="rbxassetid://119688217279444",
["badge-question-mark"]="rbxassetid://121464963737502",
["badge-russian-ruble"]="rbxassetid://108839463659864",
["badge-swiss-franc"]="rbxassetid://91447608372740",
["badge-turkish-lira"]="rbxassetid://137839965873529",
["badge-x"]="rbxassetid://122931434733842",badge=
"rbxassetid://116620312917084",
["baggage-claim"]="rbxassetid://86922213051957",ban=
"rbxassetid://90767043015246",banana=
"rbxassetid://140713420056179",bandage=
"rbxassetid://129660129590770",
["banknote-arrow-down"]="rbxassetid://139366449345199",
["banknote-arrow-up"]="rbxassetid://133758343082529",
["banknote-x"]="rbxassetid://95348701438065",banknote=
"rbxassetid://104840231536668",barcode=
"rbxassetid://118473018143689",barrel=
"rbxassetid://130647115622774",baseline=
"rbxassetid://124677132511270",bath=
"rbxassetid://76031400297942",
["battery-charging"]="rbxassetid://80139357470047",
["battery-full"]="rbxassetid://70906718268972",
["battery-low"]="rbxassetid://139659256984314",
["battery-medium"]="rbxassetid://105934079398915",
["battery-plus"]="rbxassetid://91931341486966",
["battery-warning"]="rbxassetid://115230083817257",battery=
"rbxassetid://70765800346189",beaker=
"rbxassetid://80902539995520",
["bean-off"]="rbxassetid://98164436608714",bean=
"rbxassetid://89491967076869",
["bed-double"]="rbxassetid://73820193212911",
["bed-single"]="rbxassetid://113423940880634",bed=
"rbxassetid://97726529032925",beef=
"rbxassetid://105850162318915",
["beer-off"]="rbxassetid://120333134736361",beer=
"rbxassetid://116404978807744",
["bell-dot"]="rbxassetid://93161277118810",
["bell-electric"]="rbxassetid://100277767266983",
["bell-minus"]="rbxassetid://126334890449727",
["bell-off"]="rbxassetid://78560046118930",
["bell-plus"]="rbxassetid://77014333795836",
["bell-ring"]="rbxassetid://94612128913941",bell=
"rbxassetid://97392696311902",
["between-horizontal-end"]="rbxassetid://81602774794322",
["between-horizontal-start"]="rbxassetid://76112384929846",
["between-vertical-end"]="rbxassetid://72817612571631",
["between-vertical-start"]="rbxassetid://85278312190301",
["biceps-flexed"]="rbxassetid://82004462003936",bike=
"rbxassetid://102930322246035",binary=
"rbxassetid://91751953950088",binoculars=
"rbxassetid://101460003267896",biohazard=
"rbxassetid://95956532900432",bird=
"rbxassetid://132284145117371",birdhouse=
"rbxassetid://83999157401433",bitcoin=
"rbxassetid://95459240442938",blend=
"rbxassetid://111679612185257",blinds=
"rbxassetid://71164165283925",blocks=
"rbxassetid://72212693357737",
["bluetooth-connected"]="rbxassetid://96315134002985",
["bluetooth-off"]="rbxassetid://80600044218117",
["bluetooth-searching"]="rbxassetid://100673019606426",bluetooth=
"rbxassetid://90506573139443",bold=
"rbxassetid://116141470019166",bolt=
"rbxassetid://102881251417484",bomb=
"rbxassetid://139223800924636",bone=
"rbxassetid://111242153474115",
["book-a"]="rbxassetid://104067275658465",
["book-alert"]="rbxassetid://124159928044853",
["book-audio"]="rbxassetid://109208148317037",
["book-check"]="rbxassetid://115999656081696",
["book-copy"]="rbxassetid://108543407492005",
["book-dashed"]="rbxassetid://127430784795958",
["book-down"]="rbxassetid://101011730128222",
["book-headphones"]="rbxassetid://108670200799574",
["book-heart"]="rbxassetid://112788845135284",
["book-image"]="rbxassetid://80808285757226",
["book-key"]="rbxassetid://116024426170705",
["book-lock"]="rbxassetid://118765061220571",
["book-marked"]="rbxassetid://73211024251780",
["book-minus"]="rbxassetid://112724962046282",
["book-open-check"]="rbxassetid://130848362492667",
["book-open-text"]="rbxassetid://100629528672195",
["book-open"]="rbxassetid://129845326810392",
["book-plus"]="rbxassetid://140267785051233",
["book-text"]="rbxassetid://94011772484232",
["book-type"]="rbxassetid://97817304725443",
["book-up-2"]="rbxassetid://130161620853665",
["book-up"]="rbxassetid://98640174079190",
["book-user"]="rbxassetid://128489189240523",
["book-x"]="rbxassetid://118754548186537",book=
"rbxassetid://125383279695672",
["bookmark-check"]="rbxassetid://93940443347986",
["bookmark-minus"]="rbxassetid://96807096039910",
["bookmark-plus"]="rbxassetid://121469724491615",
["bookmark-x"]="rbxassetid://112272342584706",bookmark=
"rbxassetid://121093149326239",
["boom-box"]="rbxassetid://99901322535868",
["bot-message-square"]="rbxassetid://96145330292478",
["bot-off"]="rbxassetid://140417690560013",bot=
"rbxassetid://80451686744860",
["bottle-wine"]="rbxassetid://131675403196921",
["bow-arrow"]="rbxassetid://124089655150375",box=
"rbxassetid://101768155599700",boxes=
"rbxassetid://136372617578355",braces=
"rbxassetid://117761094704041",brackets=
"rbxassetid://74368995728099",
["brain-circuit"]="rbxassetid://70547962410202",
["brain-cog"]="rbxassetid://132039205501538",brain=
"rbxassetid://92424107303177",
["brick-wall-fire"]="rbxassetid://92980588705520",
["brick-wall-shield"]="rbxassetid://75954432775071",
["brick-wall"]="rbxassetid://112878522258821",
["briefcase-business"]="rbxassetid://129135125207283",
["briefcase-conveyor-belt"]="rbxassetid://108665725653714",
["briefcase-medical"]="rbxassetid://119917756334087",briefcase=
"rbxassetid://96754188164225",
["bring-to-front"]="rbxassetid://132975903553748",
["brush-cleaning"]="rbxassetid://71728977448805",brush=
"rbxassetid://127035535799640",bubbles=
"rbxassetid://106183424168227",
["bug-off"]="rbxassetid://88020025049245",
["bug-play"]="rbxassetid://80107955888092",bug=
"rbxassetid://83626408925438",
["building-2"]="rbxassetid://77873775611951",building=
"rbxassetid://110616258983082",
["bus-front"]="rbxassetid://89863432456045",bus=
"rbxassetid://133798469717463",
["cable-car"]="rbxassetid://128643682205596",cable=
"rbxassetid://128449944504901",
["cake-slice"]="rbxassetid://136769828413242",cake=
"rbxassetid://103131590503275",calculator=
"rbxassetid://74915716529646",
["calendar-1"]="rbxassetid://98458364171044",
["calendar-arrow-down"]="rbxassetid://108415736543437",
["calendar-arrow-up"]="rbxassetid://70574654109118",
["calendar-check-2"]="rbxassetid://120231170248276",
["calendar-check"]="rbxassetid://71551019465748",
["calendar-clock"]="rbxassetid://119132152594595",
["calendar-cog"]="rbxassetid://122402172360287",
["calendar-days"]="rbxassetid://99072017568595",
["calendar-fold"]="rbxassetid://117368871270394",
["calendar-heart"]="rbxassetid://88839008103676",
["calendar-minus-2"]="rbxassetid://98846170279891",
["calendar-minus"]="rbxassetid://137354318924383",
["calendar-off"]="rbxassetid://109726151749217",
["calendar-plus-2"]="rbxassetid://112264562093883",
["calendar-plus"]="rbxassetid://125266115249843",
["calendar-range"]="rbxassetid://103641849247576",
["calendar-search"]="rbxassetid://92010083223634",
["calendar-sync"]="rbxassetid://78082218499697",
["calendar-x-2"]="rbxassetid://107518051061147",
["calendar-x"]="rbxassetid://106703374806500",calendar=
"rbxassetid://114792700814035",
["camera-off"]="rbxassetid://81057636835256",camera=
"rbxassetid://79950339943067",
["candy-cane"]="rbxassetid://71689468772492",
["candy-off"]="rbxassetid://110232752314832",candy=
"rbxassetid://107812129154678",cannabis=
"rbxassetid://98792006538601",
["captions-off"]="rbxassetid://105223545364193",captions=
"rbxassetid://104960225031445",
["car-front"]="rbxassetid://87380942739063",
["car-taxi-front"]="rbxassetid://122455403384057",car=
"rbxassetid://121065933462582",caravan=
"rbxassetid://120070979471783",
["card-sim"]="rbxassetid://134490550095771",carrot=
"rbxassetid://119118221444304",
["case-lower"]="rbxassetid://129303130603241",
["case-sensitive"]="rbxassetid://125410273293056",
["case-upper"]="rbxassetid://111633433531325",
["cassette-tape"]="rbxassetid://137065788934157",cast=
"rbxassetid://98202245922071",castle=
"rbxassetid://119275077187784",cat=
"rbxassetid://124252153404931",cctv=
"rbxassetid://99979894766624",
["chart-area"]="rbxassetid://123446436762366",
["chart-bar-big"]="rbxassetid://72336824986044",
["chart-bar-decreasing"]="rbxassetid://107217459044963",
["chart-bar-increasing"]="rbxassetid://88268905998571",
["chart-bar-stacked"]="rbxassetid://98478751113024",
["chart-bar"]="rbxassetid://105389816384108",
["chart-candlestick"]="rbxassetid://125676898615697",
["chart-column-big"]="rbxassetid://98598733210787",
["chart-column-decreasing"]="rbxassetid://73586137373563",
["chart-column-increasing"]="rbxassetid://120421615068601",
["chart-column-stacked"]="rbxassetid://86031449675105",
["chart-column"]="rbxassetid://97915995538580",
["chart-gantt"]="rbxassetid://88811660555940",
["chart-line"]="rbxassetid://101833156055618",
["chart-network"]="rbxassetid://104027882693561",
["chart-no-axes-column-decreasing"]="rbxassetid://123371717192542",
["chart-no-axes-column-increasing"]="rbxassetid://140383830943049",
["chart-no-axes-column"]="rbxassetid://94078751170351",
["chart-no-axes-combined"]="rbxassetid://121424233161912",
["chart-no-axes-gantt"]="rbxassetid://131936541106368",
["chart-pie"]="rbxassetid://113412261630136",
["chart-scatter"]="rbxassetid://108217585014571",
["chart-spline"]="rbxassetid://90307460742494",
["check-check"]="rbxassetid://95183312173858",
["check-line"]="rbxassetid://115122343485290",check=
"rbxassetid://93898873302694",
["chef-hat"]="rbxassetid://121744015002573",cherry=
"rbxassetid://139519182403183",
["chess-bishop"]="rbxassetid://121701705580238",
["chess-king"]="rbxassetid://90885687223462",
["chess-knight"]="rbxassetid://96467707042169",
["chess-pawn"]="rbxassetid://111318574652751",
["chess-queen"]="rbxassetid://98304702099749",
["chess-rook"]="rbxassetid://76223925830262",
["chevron-down"]="rbxassetid://134243273101015",
["chevron-first"]="rbxassetid://105243363790238",
["chevron-last"]="rbxassetid://89268452603731",
["chevron-left"]="rbxassetid://73780377692148",
["chevron-right"]="rbxassetid://92473583511724",
["chevron-up"]="rbxassetid://122444883127455",
["chevrons-down-up"]="rbxassetid://139404716013205",
["chevrons-down"]="rbxassetid://100524612205956",
["chevrons-left-right-ellipsis"]="rbxassetid://125035817741526",
["chevrons-left-right"]="rbxassetid://87910685945204",
["chevrons-left"]="rbxassetid://82617201744347",
["chevrons-right-left"]="rbxassetid://87149546686569",
["chevrons-right"]="rbxassetid://139121276490483",
["chevrons-up-down"]="rbxassetid://131833120209646",
["chevrons-up"]="rbxassetid://100467452364672",chromium=
"rbxassetid://128165143739006",church=
"rbxassetid://113714744350666",
["cigarette-off"]="rbxassetid://77797883078452",
["circle-alert"]="rbxassetid://83898160590116",
["circle-arrow-down"]="rbxassetid://95901860261344",
["circle-arrow-left"]="rbxassetid://102148876968988",
["circle-arrow-out-down-left"]="rbxassetid://140598097856694",
["circle-arrow-out-down-right"]="rbxassetid://119952801379305",
["circle-arrow-out-up-left"]="rbxassetid://132858212688303",
["circle-arrow-out-up-right"]="rbxassetid://81783743753173",
["circle-arrow-right"]="rbxassetid://70786767999559",
["circle-arrow-up"]="rbxassetid://84395128546494",
["circle-check-big"]="rbxassetid://93202927221730",
["circle-check"]="rbxassetid://85262178816537",
["circle-chevron-down"]="rbxassetid://137069490345718",
["circle-chevron-left"]="rbxassetid://130250009740827",
["circle-chevron-right"]="rbxassetid://125943696958495",
["circle-chevron-up"]="rbxassetid://111223574026321",
["circle-dashed"]="rbxassetid://126799443883746",
["circle-divide"]="rbxassetid://106398997754208",
["circle-dollar-sign"]="rbxassetid://91106238890387",
["circle-dot-dashed"]="rbxassetid://111451232827180",
["circle-dot"]="rbxassetid://82947033619201",
["circle-ellipsis"]="rbxassetid://91687150884779",
["circle-equal"]="rbxassetid://95133963751438",
["circle-fading-arrow-up"]="rbxassetid://104648212910336",
["circle-fading-plus"]="rbxassetid://91847890443490",
["circle-gauge"]="rbxassetid://108157549473765",
["circle-minus"]="rbxassetid://133556159576809",
["circle-off"]="rbxassetid://97923456918886",
["circle-parking-off"]="rbxassetid://128369410981252",
["circle-parking"]="rbxassetid://124034962915196",
["circle-pause"]="rbxassetid://139337739700879",
["circle-percent"]="rbxassetid://133311912860256",
["circle-play"]="rbxassetid://120408917249739",
["circle-plus"]="rbxassetid://113157136350384",
["circle-pound-sterling"]="rbxassetid://105476153083828",
["circle-power"]="rbxassetid://140676030155098",
["circle-question-mark"]="rbxassetid://97516698664325",
["circle-slash-2"]="rbxassetid://136766902186549",
["circle-slash"]="rbxassetid://125206439913049",
["circle-small"]="rbxassetid://73685402843600",
["circle-star"]="rbxassetid://120318414957104",
["circle-stop"]="rbxassetid://87400503942659",
["circle-user-round"]="rbxassetid://95489465399880",
["circle-user"]="rbxassetid://136220511671311",
["circle-x"]="rbxassetid://76821953846248",circle=
"rbxassetid://130359823580534",
["circuit-board"]="rbxassetid://107695264369312",citrus=
"rbxassetid://139018222976433",clapperboard=
"rbxassetid://132660667070200",
["clipboard-check"]="rbxassetid://92649798577170",
["clipboard-clock"]="rbxassetid://123957515687745",
["clipboard-copy"]="rbxassetid://125851897718493",
["clipboard-list"]="rbxassetid://96460215958908",
["clipboard-minus"]="rbxassetid://107968008485671",
["clipboard-paste"]="rbxassetid://74382068849983",
["clipboard-pen-line"]="rbxassetid://77711589791615",
["clipboard-pen"]="rbxassetid://75290966822953",
["clipboard-plus"]="rbxassetid://134285318675662",
["clipboard-type"]="rbxassetid://89949374318028",
["clipboard-x"]="rbxassetid://102222456890103",clipboard=
"rbxassetid://89601995828423",
["clock-1"]="rbxassetid://129363225422045",
["clock-10"]="rbxassetid://104332695855541",
["clock-11"]="rbxassetid://119023205186105",
["clock-12"]="rbxassetid://117789618723068",
["clock-2"]="rbxassetid://134710777209413",
["clock-3"]="rbxassetid://136385631189327",
["clock-4"]="rbxassetid://121808839832144",
["clock-5"]="rbxassetid://85082019959457",
["clock-6"]="rbxassetid://71009733505593",
["clock-7"]="rbxassetid://103111188546225",
["clock-8"]="rbxassetid://110059272125337",
["clock-9"]="rbxassetid://77610027126437",
["clock-alert"]="rbxassetid://97157344465162",
["clock-arrow-down"]="rbxassetid://92349314416042",
["clock-arrow-up"]="rbxassetid://111484286332629",
["clock-check"]="rbxassetid://85231630218857",
["clock-fading"]="rbxassetid://93205297285245",
["clock-plus"]="rbxassetid://93367709263150",clock=
"rbxassetid://121808839832144",
["closed-caption"]="rbxassetid://99832644030788",
["cloud-alert"]="rbxassetid://91967273658626",
["cloud-check"]="rbxassetid://97318598202432",
["cloud-cog"]="rbxassetid://96497764065749",
["cloud-download"]="rbxassetid://121435581993566",
["cloud-drizzle"]="rbxassetid://139525315752605",
["cloud-fog"]="rbxassetid://76650233148776",
["cloud-hail"]="rbxassetid://72320462748242",
["cloud-lightning"]="rbxassetid://133517088924849",
["cloud-moon-rain"]="rbxassetid://127667837827018",
["cloud-moon"]="rbxassetid://71938114737914",
["cloud-off"]="rbxassetid://131907154501444",
["cloud-rain-wind"]="rbxassetid://107414583736721",
["cloud-rain"]="rbxassetid://105547081967408",
["cloud-snow"]="rbxassetid://72307126270226",
["cloud-sun-rain"]="rbxassetid://99041604425705",
["cloud-sun"]="rbxassetid://86114208148727",
["cloud-upload"]="rbxassetid://93307473217005",cloud=
"rbxassetid://121226497050352",cloudy=
"rbxassetid://105360479023346",clover=
"rbxassetid://74925550436750",club=
"rbxassetid://108490365816628",
["code-xml"]="rbxassetid://130150477351734",code=
"rbxassetid://107380207681249",codepen=
"rbxassetid://135643965971885",codesandbox=
"rbxassetid://106911852964823",coffee=
"rbxassetid://106864403231093",cog=
"rbxassetid://116544501716299",coins=
"rbxassetid://116510979641930",
["columns-2"]="rbxassetid://113004100221850",
["columns-3-cog"]="rbxassetid://121589691981064",
["columns-3"]="rbxassetid://115223357399375",
["columns-4"]="rbxassetid://130807991968419",combine=
"rbxassetid://79908476334048",command=
"rbxassetid://93648221906330",compass=
"rbxassetid://115123411028382",component=
"rbxassetid://110027788875080",computer=
"rbxassetid://77480056459407",
["concierge-bell"]="rbxassetid://140384259310436",cone=
"rbxassetid://97759550688437",construction=
"rbxassetid://106539489968173",
["contact-round"]="rbxassetid://71907624112229",contact=
"rbxassetid://75868297719012",container=
"rbxassetid://91507237573499",contrast=
"rbxassetid://112796643981497",cookie=
"rbxassetid://73159504540002",
["cooking-pot"]="rbxassetid://94959783129799",
["copy-check"]="rbxassetid://91177247988892",
["copy-minus"]="rbxassetid://109524509933035",
["copy-plus"]="rbxassetid://113618379616952",
["copy-slash"]="rbxassetid://93805787810390",
["copy-x"]="rbxassetid://106557557978061",copy=
"rbxassetid://78979572434545",copyleft=
"rbxassetid://78559055698593",copyright=
"rbxassetid://129433635747111",
["corner-down-left"]="rbxassetid://90473561177832",
["corner-down-right"]="rbxassetid://86512767702085",
["corner-left-down"]="rbxassetid://139876989150630",
["corner-left-up"]="rbxassetid://126228268096099",
["corner-right-down"]="rbxassetid://89237035551302",
["corner-right-up"]="rbxassetid://112851237026705",
["corner-up-left"]="rbxassetid://84669279763024",
["corner-up-right"]="rbxassetid://115099889693145",cpu=
"rbxassetid://77549309870247",
["creative-commons"]="rbxassetid://90408210735312",
["credit-card"]="rbxassetid://99163352872346",croissant=
"rbxassetid://130710485559420",crop=
"rbxassetid://116344601101413",cross=
"rbxassetid://101833377863588",crosshair=
"rbxassetid://134242818164054",crown=
"rbxassetid://127843403295538",cuboid=
"rbxassetid://75618807946111",
["cup-soda"]="rbxassetid://121098640829562",currency=
"rbxassetid://90551250119972",cylinder=
"rbxassetid://90569677179169",dam=
"rbxassetid://76874486231393",
["database-backup"]="rbxassetid://103403210984699",
["database-zap"]="rbxassetid://131199921258418",database=
"rbxassetid://126791525623846",
["decimals-arrow-left"]="rbxassetid://120198500638749",
["decimals-arrow-right"]="rbxassetid://118263047146797",delete=
"rbxassetid://126279426372342",dessert=
"rbxassetid://71508133278830",diameter=
"rbxassetid://97429051503783",
["diamond-minus"]="rbxassetid://128989071438290",
["diamond-percent"]="rbxassetid://107717860105959",
["diamond-plus"]="rbxassetid://134701163723675",diamond=
"rbxassetid://105846996304890",
["dice-1"]="rbxassetid://112650149591038",
["dice-2"]="rbxassetid://112278274566793",
["dice-3"]="rbxassetid://118526270626312",
["dice-4"]="rbxassetid://113365650364004",
["dice-5"]="rbxassetid://72768312430593",
["dice-6"]="rbxassetid://85376239182543",dices=
"rbxassetid://81268120302865",diff=
"rbxassetid://135052708609715",
["disc-2"]="rbxassetid://91419420404185",
["disc-3"]="rbxassetid://135470554736048",
["disc-album"]="rbxassetid://74693460404344",disc=
"rbxassetid://101908120120777",divide=
"rbxassetid://136678191878278",
["dna-off"]="rbxassetid://89612426361540",dna=
"rbxassetid://74007982981741",dock=
"rbxassetid://121997427160252",dog=
"rbxassetid://71920105558570",
["dollar-sign"]="rbxassetid://127320961224019",donut=
"rbxassetid://72204922742657",
["door-closed-locked"]="rbxassetid://74027613267551",
["door-closed"]="rbxassetid://136249099949073",
["door-open"]="rbxassetid://91306356501736",dot=
"rbxassetid://137321056643916",download=
"rbxassetid://134814648082393",
["drafting-compass"]="rbxassetid://99701976182841",drama=
"rbxassetid://110297795801577",dribbble=
"rbxassetid://80231809663849",drill=
"rbxassetid://108644821412796",drone=
"rbxassetid://117299095794783",
["droplet-off"]="rbxassetid://119365002225172",droplet=
"rbxassetid://100597455015098",droplets=
"rbxassetid://140111846025180",drum=
"rbxassetid://136979060344890",drumstick=
"rbxassetid://104662462521709",dumbbell=
"rbxassetid://80277236776212",
["ear-off"]="rbxassetid://87421916192807",ear=
"rbxassetid://121894949934209",
["earth-lock"]="rbxassetid://88814147073745",earth=
"rbxassetid://76231597751076",eclipse=
"rbxassetid://114829622118222",
["egg-fried"]="rbxassetid://90622538210545",
["egg-off"]="rbxassetid://92288321309285",egg=
"rbxassetid://117851493400222",
["ellipsis-vertical"]="rbxassetid://117978708573781",ellipsis=
"rbxassetid://140019550645825",
["equal-approximately"]="rbxassetid://105382689698323",
["equal-not"]="rbxassetid://76864449458032",equal=
"rbxassetid://123467780715624",eraser=
"rbxassetid://133957773112410",
["ethernet-port"]="rbxassetid://75391715149314",euro=
"rbxassetid://72229646524456",
["ev-charger"]="rbxassetid://97906158859623",expand=
"rbxassetid://137492887754537",
["external-link"]="rbxassetid://129331830773832",
["eye-closed"]="rbxassetid://111063268625789",
["eye-off"]="rbxassetid://135928786788378",eye=
"rbxassetid://100033680381365",facebook=
"rbxassetid://72098528632192",factory=
"rbxassetid://102170024318039",fan=
"rbxassetid://78391400440696",
["fast-forward"]="rbxassetid://121615540167909",feather=
"rbxassetid://91872927606406",fence=
"rbxassetid://123451565578029",
["ferris-wheel"]="rbxassetid://79729205796176",figma=
"rbxassetid://134182122852301",
["file-archive"]="rbxassetid://77018106869967",
["file-axis-3d"]="rbxassetid://133912328009885",
["file-badge"]="rbxassetid://74564895394477",
["file-box"]="rbxassetid://119264004071690",
["file-braces-corner"]="rbxassetid://77253337986109",
["file-braces"]="rbxassetid://95314128621234",
["file-chart-column-increasing"]="rbxassetid://134449481172067",
["file-chart-column"]="rbxassetid://82048481252560",
["file-chart-line"]="rbxassetid://71954360551345",
["file-chart-pie"]="rbxassetid://81072193564497",
["file-check-corner"]="rbxassetid://76295552859171",
["file-check"]="rbxassetid://82604001452455",
["file-clock"]="rbxassetid://102325208830990",
["file-code-corner"]="rbxassetid://78293841184371",
["file-code"]="rbxassetid://130978036895504",
["file-cog"]="rbxassetid://101385347151368",
["file-diff"]="rbxassetid://96147216772241",
["file-digit"]="rbxassetid://89220220354580",
["file-down"]="rbxassetid://120650154178290",
["file-exclamation-point"]="rbxassetid://102821865889635",
["file-headphone"]="rbxassetid://100533735901986",
["file-heart"]="rbxassetid://132214916401696",
["file-image"]="rbxassetid://123334057511782",
["file-input"]="rbxassetid://124728604166044",
["file-key"]="rbxassetid://118790255921100",
["file-lock"]="rbxassetid://72170228691242",
["file-minus-corner"]="rbxassetid://119263271735124",
["file-minus"]="rbxassetid://111014798459222",
["file-music"]="rbxassetid://134948051536671",
["file-output"]="rbxassetid://92146832572911",
["file-pen-line"]="rbxassetid://104622936345006",
["file-pen"]="rbxassetid://79556179730240",
["file-play"]="rbxassetid://89006821567838",
["file-plus-corner"]="rbxassetid://76544604043974",
["file-plus"]="rbxassetid://78881710800060",
["file-question-mark"]="rbxassetid://127617422859576",
["file-scan"]="rbxassetid://129480105228213",
["file-search-corner"]="rbxassetid://90974165234008",
["file-search"]="rbxassetid://97780235974933",
["file-signal"]="rbxassetid://122070252538165",
["file-sliders"]="rbxassetid://85787771732439",
["file-spreadsheet"]="rbxassetid://134501869359270",
["file-stack"]="rbxassetid://138929929862605",
["file-symlink"]="rbxassetid://91865722036510",
["file-terminal"]="rbxassetid://116757454755476",
["file-text"]="rbxassetid://90496405707281",
["file-type-corner"]="rbxassetid://124902230275209",
["file-type"]="rbxassetid://115272552799361",
["file-up"]="rbxassetid://131173039312748",
["file-user"]="rbxassetid://99552018455009",
["file-video-camera"]="rbxassetid://81719056173960",
["file-volume"]="rbxassetid://111264764438958",
["file-x-corner"]="rbxassetid://87554136773609",
["file-x"]="rbxassetid://107333775515154",file=
"rbxassetid://74748492079329",files=
"rbxassetid://102806336233202",film=
"rbxassetid://120978945609706",fingerprint=
"rbxassetid://112173305232811",
["fire-extinguisher"]="rbxassetid://111643493006960",
["fish-off"]="rbxassetid://89756724887508",
["fish-symbol"]="rbxassetid://118475177681618",fish=
"rbxassetid://124360663785796",
["flag-off"]="rbxassetid://112944528856799",
["flag-triangle-left"]="rbxassetid://88045221285272",
["flag-triangle-right"]="rbxassetid://108292480304566",flag=
"rbxassetid://78183383236196",
["flame-kindling"]="rbxassetid://139728976917928",flame=
"rbxassetid://98218034436456",
["flashlight-off"]="rbxassetid://79780362871740",flashlight=
"rbxassetid://100286985600444",
["flask-conical-off"]="rbxassetid://112597970025298",
["flask-conical"]="rbxassetid://128406680901165",
["flask-round"]="rbxassetid://127508287324940",
["flip-horizontal-2"]="rbxassetid://103726993598186",
["flip-horizontal"]="rbxassetid://122937530107837",
["flip-vertical-2"]="rbxassetid://103836358956328",
["flip-vertical"]="rbxassetid://108003917346888",
["flower-2"]="rbxassetid://72934574245145",flower=
"rbxassetid://86129438272762",focus=
"rbxassetid://87493973153317",
["fold-horizontal"]="rbxassetid://92835712442240",
["fold-vertical"]="rbxassetid://108873727253656",
["folder-archive"]="rbxassetid://97312009460206",
["folder-check"]="rbxassetid://128492920904557",
["folder-clock"]="rbxassetid://111964836738545",
["folder-closed"]="rbxassetid://118286209350843",
["folder-code"]="rbxassetid://70624096349370",
["folder-cog"]="rbxassetid://85299519462846",
["folder-dot"]="rbxassetid://138687772725278",
["folder-down"]="rbxassetid://118044108459225",
["folder-git-2"]="rbxassetid://101394054141166",
["folder-git"]="rbxassetid://121885778095158",
["folder-heart"]="rbxassetid://79104747211105",
["folder-input"]="rbxassetid://90699920697871",
["folder-kanban"]="rbxassetid://78313285104072",
["folder-key"]="rbxassetid://85270407596791",
["folder-lock"]="rbxassetid://119201572260567",
["folder-minus"]="rbxassetid://85648718999010",
["folder-open-dot"]="rbxassetid://74741494767354",
["folder-open"]="rbxassetid://76018996254888",
["folder-output"]="rbxassetid://101532447937612",
["folder-pen"]="rbxassetid://112770491173911",
["folder-plus"]="rbxassetid://91865663406119",
["folder-root"]="rbxassetid://103333751154693",
["folder-search-2"]="rbxassetid://71276453442655",
["folder-search"]="rbxassetid://110568075123861",
["folder-symlink"]="rbxassetid://127485747227189",
["folder-sync"]="rbxassetid://91544602659796",
["folder-tree"]="rbxassetid://85577554337861",
["folder-up"]="rbxassetid://72008269765857",
["folder-x"]="rbxassetid://91699618247635",folder=
"rbxassetid://80846616596607",folders=
"rbxassetid://110351216219061",footprints=
"rbxassetid://139192589041315",forklift=
"rbxassetid://72030930983101",forward=
"rbxassetid://97545944739523",frame=
"rbxassetid://109080612832751",framer=
"rbxassetid://108384807262391",frown=
"rbxassetid://124407301067982",fuel=
"rbxassetid://106447647274511",fullscreen=
"rbxassetid://77793665526178",
["funnel-plus"]="rbxassetid://100780233821928",
["funnel-x"]="rbxassetid://70984385812555",funnel=
"rbxassetid://108829540827529",
["gallery-horizontal-end"]="rbxassetid://74672430161161",
["gallery-horizontal"]="rbxassetid://80004001442122",
["gallery-thumbnails"]="rbxassetid://136219289862706",
["gallery-vertical-end"]="rbxassetid://106461402088317",
["gallery-vertical"]="rbxassetid://119299431466725",
["gamepad-2"]="rbxassetid://92483947987410",
["gamepad-directional"]="rbxassetid://84342305212226",gamepad=
"rbxassetid://121607283959010",gauge=
"rbxassetid://110273524101447",gavel=
"rbxassetid://78952298198456",gem=
"rbxassetid://112904952151156",
["georgian-lari"]="rbxassetid://98084432591687",ghost=
"rbxassetid://113822048130017",gift=
"rbxassetid://109855212076373",
["git-branch-minus"]="rbxassetid://97385010649411",
["git-branch-plus"]="rbxassetid://125944221134316",
["git-branch"]="rbxassetid://90490195516649",
["git-commit-horizontal"]="rbxassetid://133646041800147",
["git-commit-vertical"]="rbxassetid://122098032990350",
["git-compare-arrows"]="rbxassetid://84874426520216",
["git-compare"]="rbxassetid://91945124438792",
["git-fork"]="rbxassetid://89954992404765",
["git-graph"]="rbxassetid://86166832019304",
["git-merge"]="rbxassetid://131833355158059",
["git-pull-request-arrow"]="rbxassetid://94507974577439",
["git-pull-request-closed"]="rbxassetid://78070600389091",
["git-pull-request-create-arrow"]="rbxassetid://127422677061091",
["git-pull-request-create"]="rbxassetid://105929577383926",
["git-pull-request-draft"]="rbxassetid://76173459869943",
["git-pull-request"]="rbxassetid://138463010991471",github=
"rbxassetid://120349554354380",gitlab=
"rbxassetid://114054627192933",
["glass-water"]="rbxassetid://115526102400988",glasses=
"rbxassetid://87936407455373",
["globe-lock"]="rbxassetid://134065526704402",globe=
"rbxassetid://114238209622913",goal=
"rbxassetid://120517954878160",gpu=
"rbxassetid://95577823614219",
["graduation-cap"]="rbxassetid://93771896340220",grape=
"rbxassetid://134760640415561",
["grid-2x2-check"]="rbxassetid://138468840220821",
["grid-2x2-plus"]="rbxassetid://91811610580247",
["grid-2x2-x"]="rbxassetid://72407303981388",
["grid-2x2"]="rbxassetid://99050491897640",
["grid-3x2"]="rbxassetid://95528684210010",
["grid-3x3"]="rbxassetid://70419024781206",
["grip-horizontal"]="rbxassetid://136255899715930",
["grip-vertical"]="rbxassetid://137183678565296",grip=
"rbxassetid://109058783556768",group=
"rbxassetid://107643418926671",guitar=
"rbxassetid://75915531867926",ham=
"rbxassetid://74465607934635",hamburger=
"rbxassetid://93086916815495",hammer=
"rbxassetid://83545120140895",
["hand-coins"]="rbxassetid://126990543175462",
["hand-fist"]="rbxassetid://83341608917591",
["hand-grab"]="rbxassetid://88867162163985",
["hand-heart"]="rbxassetid://117507367668412",
["hand-helping"]="rbxassetid://89897738419446",
["hand-metal"]="rbxassetid://113619498548713",
["hand-platter"]="rbxassetid://88594727743168",hand=
"rbxassetid://130703864968637",handbag=
"rbxassetid://135675846264061",handshake=
"rbxassetid://78442115255814",
["hard-drive-download"]="rbxassetid://73913801230614",
["hard-drive-upload"]="rbxassetid://85762133615118",
["hard-drive"]="rbxassetid://88183305858463",
["hard-hat"]="rbxassetid://128050846767382",hash=
"rbxassetid://82890331678520",
["hat-glasses"]="rbxassetid://101165538224815",haze=
"rbxassetid://108857561768901",
["hdmi-port"]="rbxassetid://103693661037020",
["heading-1"]="rbxassetid://118129315662110",
["heading-2"]="rbxassetid://110209069670094",
["heading-3"]="rbxassetid://90267885237062",
["heading-4"]="rbxassetid://129625620307602",
["heading-5"]="rbxassetid://120386663181267",
["heading-6"]="rbxassetid://90959079775093",heading=
"rbxassetid://129254312067735",
["headphone-off"]="rbxassetid://85038251615641",headphones=
"rbxassetid://118833729589183",headset=
"rbxassetid://129269236787694",
["heart-crack"]="rbxassetid://110987638564119",
["heart-handshake"]="rbxassetid://111483078692002",
["heart-minus"]="rbxassetid://96827380163326",
["heart-off"]="rbxassetid://89748414415617",
["heart-plus"]="rbxassetid://94877796283249",
["heart-pulse"]="rbxassetid://129352925579546",heart=
"rbxassetid://116559368303288",heater=
"rbxassetid://140478466880916",helicopter=
"rbxassetid://111557171735930",hexagon=
"rbxassetid://127592089339199",highlighter=
"rbxassetid://77411555641113",history=
"rbxassetid://123980022019922",
["hop-off"]="rbxassetid://103386036934034",hop=
"rbxassetid://82778923997672",hospital=
"rbxassetid://105868763850707",hotel=
"rbxassetid://132283390859718",hourglass=
"rbxassetid://86160434939203",
["house-heart"]="rbxassetid://136054771868597",
["house-plug"]="rbxassetid://71438263712075",
["house-plus"]="rbxassetid://118495165208309",
["house-wifi"]="rbxassetid://126495519725698",house=
"rbxassetid://98755624629571",
["ice-cream-bowl"]="rbxassetid://124867218454386",
["ice-cream-cone"]="rbxassetid://90751397288639",
["id-card-lanyard"]="rbxassetid://90761480469224",
["id-card"]="rbxassetid://75354294622640",
["image-down"]="rbxassetid://78972295741235",
["image-minus"]="rbxassetid://101066016918565",
["image-off"]="rbxassetid://81934811700938",
["image-play"]="rbxassetid://129501806784210",
["image-plus"]="rbxassetid://70391970623917",
["image-up"]="rbxassetid://126610009605241",
["image-upscale"]="rbxassetid://106963545024679",images=
"rbxassetid://79350649395557",import=
"rbxassetid://116545008906029",inbox=
"rbxassetid://112591360302868",
["indian-rupee"]="rbxassetid://113038778381805",infinity=
"rbxassetid://98083086936965",info=
"rbxassetid://124560466474914",
["inspection-panel"]="rbxassetid://70905313146088",instagram=
"rbxassetid://119864798614855",italic=
"rbxassetid://96220378864282",
["iteration-ccw"]="rbxassetid://140221832794083",
["iteration-cw"]="rbxassetid://95534489554662",
["japanese-yen"]="rbxassetid://106362863465813",joystick=
"rbxassetid://99416790224739",kanban=
"rbxassetid://125934100055431",kayak=
"rbxassetid://136107544609389",
["key-round"]="rbxassetid://83619031955390",
["key-square"]="rbxassetid://94621420033649",key=
"rbxassetid://96510194465420",
["keyboard-music"]="rbxassetid://121058541758636",
["keyboard-off"]="rbxassetid://92466375369772",keyboard=
"rbxassetid://121474456068237",
["lamp-ceiling"]="rbxassetid://80032758469141",
["lamp-desk"]="rbxassetid://85290686983238",
["lamp-floor"]="rbxassetid://104585881375892",
["lamp-wall-down"]="rbxassetid://91271394132073",
["lamp-wall-up"]="rbxassetid://132141464337445",lamp=
"rbxassetid://110730830653382",
["land-plot"]="rbxassetid://96449039620294",landmark=
"rbxassetid://76885079756393",languages=
"rbxassetid://90816903776498",
["laptop-minimal-check"]="rbxassetid://114352019833865",
["laptop-minimal"]="rbxassetid://136705765566068",laptop=
"rbxassetid://111387063244975",
["lasso-select"]="rbxassetid://105609719912753",lasso=
"rbxassetid://121072936884007",laugh=
"rbxassetid://104491311361166",
["layers-2"]="rbxassetid://70536710516357",layers=
"rbxassetid://81973586053257",
["layout-dashboard"]="rbxassetid://139929981863901",
["layout-grid"]="rbxassetid://81344910161871",
["layout-list"]="rbxassetid://87462136296578",
["layout-panel-left"]="rbxassetid://125092469751491",
["layout-panel-top"]="rbxassetid://91943941515944",
["layout-template"]="rbxassetid://115564446417985",leaf=
"rbxassetid://119951075637174",
["leafy-green"]="rbxassetid://105146290493154",lectern=
"rbxassetid://106166425183862",
["library-big"]="rbxassetid://106794530191412",library=
"rbxassetid://114334671982047",
["life-buoy"]="rbxassetid://81168450671956",ligature=
"rbxassetid://111397873269411",
["lightbulb-off"]="rbxassetid://83795722296178",lightbulb=
"rbxassetid://103871245626488",
["line-squiggle"]="rbxassetid://109555164424447",
["link-2-off"]="rbxassetid://76885956296867",
["link-2"]="rbxassetid://86072351557466",link=
"rbxassetid://131607023382430",linkedin=
"rbxassetid://132842789255788",
["list-check"]="rbxassetid://72374358471156",
["list-checks"]="rbxassetid://99809353635593",
["list-chevrons-down-up"]="rbxassetid://137409641500711",
["list-chevrons-up-down"]="rbxassetid://81825351389084",
["list-collapse"]="rbxassetid://124505247702401",
["list-end"]="rbxassetid://77650610048119",
["list-filter-plus"]="rbxassetid://96385120752336",
["list-filter"]="rbxassetid://103321376129527",
["list-indent-decrease"]="rbxassetid://137879979228193",
["list-indent-increase"]="rbxassetid://79051053161201",
["list-minus"]="rbxassetid://138507965142671",
["list-music"]="rbxassetid://126380635781840",
["list-ordered"]="rbxassetid://83212528113913",
["list-plus"]="rbxassetid://112384738137814",
["list-restart"]="rbxassetid://91703153577421",
["list-start"]="rbxassetid://84828348299727",
["list-todo"]="rbxassetid://132980603752108",
["list-tree"]="rbxassetid://97685396239010",
["list-video"]="rbxassetid://93648525452489",
["list-x"]="rbxassetid://113025303988861",list=
"rbxassetid://113179976918783",
["loader-circle"]="rbxassetid://116535712789945",
["loader-pinwheel"]="rbxassetid://108513357940900",loader=
"rbxassetid://78408734580845",
["locate-fixed"]="rbxassetid://137367361548433",
["locate-off"]="rbxassetid://73729216338137",locate=
"rbxassetid://84467676590391",
["lock-keyhole-open"]="rbxassetid://110863509313073",
["lock-keyhole"]="rbxassetid://78672912777756",
["lock-open"]="rbxassetid://93597915325122",lock=
"rbxassetid://134724289526879",
["log-in"]="rbxassetid://103768533135201",
["log-out"]="rbxassetid://84895399304975",logs=
"rbxassetid://89772091251787",lollipop=
"rbxassetid://84681611583044",luggage=
"rbxassetid://76619236486400",magnet=
"rbxassetid://135162361226972",
["mail-check"]="rbxassetid://86921536259917",
["mail-minus"]="rbxassetid://81989813236553",
["mail-open"]="rbxassetid://122785416858638",
["mail-plus"]="rbxassetid://104886401588341",
["mail-question-mark"]="rbxassetid://126540170949819",
["mail-search"]="rbxassetid://135616173775287",
["mail-warning"]="rbxassetid://81495303676089",
["mail-x"]="rbxassetid://74607841705644",mail=
"rbxassetid://103945161245599",mailbox=
"rbxassetid://82765503320335",mails=
"rbxassetid://90673453450080",
["map-minus"]="rbxassetid://129525760577747",
["map-pin-check-inside"]="rbxassetid://107130529843809",
["map-pin-check"]="rbxassetid://118110914690154",
["map-pin-house"]="rbxassetid://80546885029816",
["map-pin-minus-inside"]="rbxassetid://79005529692964",
["map-pin-minus"]="rbxassetid://74518762643623",
["map-pin-off"]="rbxassetid://82474689391020",
["map-pin-pen"]="rbxassetid://113515395277504",
["map-pin-plus-inside"]="rbxassetid://134639656514430",
["map-pin-plus"]="rbxassetid://91875228967029",
["map-pin-x-inside"]="rbxassetid://126235934252379",
["map-pin-x"]="rbxassetid://101085273547316",
["map-pin"]="rbxassetid://84279202219901",
["map-pinned"]="rbxassetid://103963788475034",
["map-plus"]="rbxassetid://129388826743495",map=
"rbxassetid://95107167260947",
["mars-stroke"]="rbxassetid://131973193186828",mars=
"rbxassetid://111287112372511",martini=
"rbxassetid://82977695401058",
["maximize-2"]="rbxassetid://73085922906397",maximize=
"rbxassetid://76045941763188",medal=
"rbxassetid://79016002264450",
["megaphone-off"]="rbxassetid://124280774193935",megaphone=
"rbxassetid://118759541854879",meh=
"rbxassetid://132197867028557",
["memory-stick"]="rbxassetid://93212591343119",menu=
"rbxassetid://77021539815611",merge=
"rbxassetid://126201866476775",
["message-circle-code"]="rbxassetid://112865244991651",
["message-circle-dashed"]="rbxassetid://81525157881897",
["message-circle-heart"]="rbxassetid://101990756073677",
["message-circle-more"]="rbxassetid://92856823884663",
["message-circle-off"]="rbxassetid://134955643890328",
["message-circle-plus"]="rbxassetid://106562979649273",
["message-circle-question-mark"]="rbxassetid://107700302759934",
["message-circle-reply"]="rbxassetid://137071749508334",
["message-circle-warning"]="rbxassetid://119020096067894",
["message-circle-x"]="rbxassetid://126843387725536",
["message-circle"]="rbxassetid://127255077587058",
["message-square-code"]="rbxassetid://110968863152123",
["message-square-dashed"]="rbxassetid://107653455516238",
["message-square-diff"]="rbxassetid://75472190472625",
["message-square-dot"]="rbxassetid://127806382463916",
["message-square-heart"]="rbxassetid://75612811742074",
["message-square-lock"]="rbxassetid://81268215619563",
["message-square-more"]="rbxassetid://120139782405970",
["message-square-off"]="rbxassetid://99961019005789",
["message-square-plus"]="rbxassetid://76934450256199",
["message-square-quote"]="rbxassetid://116670768629340",
["message-square-reply"]="rbxassetid://130985622754637",
["message-square-share"]="rbxassetid://131017005324026",
["message-square-text"]="rbxassetid://94899503194205",
["message-square-warning"]="rbxassetid://138432903962261",
["message-square-x"]="rbxassetid://137285463279462",
["message-square"]="rbxassetid://83881670383280",
["messages-square"]="rbxassetid://97532166733358",
["mic-off"]="rbxassetid://82123034444822",
["mic-vocal"]="rbxassetid://99082286164362",mic=
"rbxassetid://89640799126523",microchip=
"rbxassetid://73937907669903",microscope=
"rbxassetid://116875530102782",microwave=
"rbxassetid://108411735353008",milestone=
"rbxassetid://101618292325920",
["milk-off"]="rbxassetid://72388480962742",milk=
"rbxassetid://96221903896918",
["minimize-2"]="rbxassetid://116269596042539",minimize=
"rbxassetid://121304296213645",minus=
"rbxassetid://118026365011536",
["monitor-check"]="rbxassetid://86651948439229",
["monitor-cloud"]="rbxassetid://85931096038318",
["monitor-cog"]="rbxassetid://94345128715799",
["monitor-dot"]="rbxassetid://130394010063680",
["monitor-down"]="rbxassetid://97466933743423",
["monitor-off"]="rbxassetid://74395526657953",
["monitor-pause"]="rbxassetid://76002184067562",
["monitor-play"]="rbxassetid://133018824306217",
["monitor-smartphone"]="rbxassetid://84335680433378",
["monitor-speaker"]="rbxassetid://81744810060380",
["monitor-stop"]="rbxassetid://98708958984757",
["monitor-up"]="rbxassetid://96035360858377",
["monitor-x"]="rbxassetid://126265210441423",monitor=
"rbxassetid://72664649203050",
["moon-star"]="rbxassetid://82782200506348",moon=
"rbxassetid://83380517901735",motorbike=
"rbxassetid://94580787368233",
["mountain-snow"]="rbxassetid://105315495740588",mountain=
"rbxassetid://73269957566415",
["mouse-off"]="rbxassetid://75267871697595",
["mouse-pointer-2-off"]="rbxassetid://104701076865632",
["mouse-pointer-2"]="rbxassetid://117093892862228",
["mouse-pointer-ban"]="rbxassetid://106849413057133",
["mouse-pointer-click"]="rbxassetid://107150227368485",
["mouse-pointer"]="rbxassetid://72322454962935",mouse=
"rbxassetid://73096068864710",
["move-3d"]="rbxassetid://103365982054003",
["move-diagonal-2"]="rbxassetid://117298577948096",
["move-diagonal"]="rbxassetid://101433481954184",
["move-down-left"]="rbxassetid://102819433534567",
["move-down-right"]="rbxassetid://101479760041877",
["move-down"]="rbxassetid://70510115135583",
["move-horizontal"]="rbxassetid://88513523439149",
["move-left"]="rbxassetid://137614740247980",
["move-right"]="rbxassetid://132455779472989",
["move-up-left"]="rbxassetid://139079815540148",
["move-up-right"]="rbxassetid://105885140592646",
["move-up"]="rbxassetid://84505444262658",
["move-vertical"]="rbxassetid://86234730730899",move=
"rbxassetid://116138709011735",
["music-2"]="rbxassetid://134397426600888",
["music-3"]="rbxassetid://94466120066498",
["music-4"]="rbxassetid://132459323665838",music=
"rbxassetid://113343203848535",
["navigation-2-off"]="rbxassetid://116569611780763",
["navigation-2"]="rbxassetid://81889066747907",
["navigation-off"]="rbxassetid://87003270290777",navigation=
"rbxassetid://79308213542922",network=
"rbxassetid://127410729922644",newspaper=
"rbxassetid://123479530460544",nfc=
"rbxassetid://76822396542242",
["non-binary"]="rbxassetid://78442360386235",
["notebook-pen"]="rbxassetid://140380614761023",
["notebook-tabs"]="rbxassetid://127371085570083",
["notebook-text"]="rbxassetid://93061585217270",notebook=
"rbxassetid://136132108664987",
["notepad-text-dashed"]="rbxassetid://135793446376219",
["notepad-text"]="rbxassetid://93404682958966",
["nut-off"]="rbxassetid://78795397311573",nut=
"rbxassetid://127146410705656",
["octagon-alert"]="rbxassetid://140438367956051",
["octagon-minus"]="rbxassetid://74720436795421",
["octagon-pause"]="rbxassetid://103161463909039",
["octagon-x"]="rbxassetid://90498161006311",octagon=
"rbxassetid://120803515514852",omega=
"rbxassetid://70414080018786",option=
"rbxassetid://100776883894054",orbit=
"rbxassetid://108926136860562",origami=
"rbxassetid://136020626667101",
["package-2"]="rbxassetid://70394974762575",
["package-check"]="rbxassetid://102374216055130",
["package-minus"]="rbxassetid://114492858789692",
["package-open"]="rbxassetid://132890233237818",
["package-plus"]="rbxassetid://129261988138366",
["package-search"]="rbxassetid://95465120894145",
["package-x"]="rbxassetid://70818501607442",package=
"rbxassetid://97261141732706",
["paint-bucket"]="rbxassetid://124275586663284",
["paint-roller"]="rbxassetid://115248074358348",
["paintbrush-vertical"]="rbxassetid://105151296591292",paintbrush=
"rbxassetid://125572663700289",palette=
"rbxassetid://86350350950064",panda=
"rbxassetid://132509022802512",
["panel-bottom-close"]="rbxassetid://74287004071159",
["panel-bottom-dashed"]="rbxassetid://131084651621603",
["panel-bottom-open"]="rbxassetid://107768659586540",
["panel-bottom"]="rbxassetid://132127145048511",
["panel-left-close"]="rbxassetid://126579818823552",
["panel-left-dashed"]="rbxassetid://75536606374585",
["panel-left-open"]="rbxassetid://111075816195767",
["panel-left-right-dashed"]="rbxassetid://110100707973959",
["panel-left"]="rbxassetid://97419752870313",
["panel-right-close"]="rbxassetid://139528655524132",
["panel-right-dashed"]="rbxassetid://94959793877311",
["panel-right-open"]="rbxassetid://118114419142794",
["panel-right"]="rbxassetid://116365035443156",
["panel-top-bottom-dashed"]="rbxassetid://134737235653344",
["panel-top-close"]="rbxassetid://83578325777808",
["panel-top-dashed"]="rbxassetid://70522913169237",
["panel-top-open"]="rbxassetid://137959875507454",
["panel-top"]="rbxassetid://75838479462875",
["panels-left-bottom"]="rbxassetid://72996856149149",
["panels-right-bottom"]="rbxassetid://90659068960726",
["panels-top-left"]="rbxassetid://79858853850600",paperclip=
"rbxassetid://92088291163453",parentheses=
"rbxassetid://78950955173096",
["parking-meter"]="rbxassetid://84652733960568",
["party-popper"]="rbxassetid://111626795712193",pause=
"rbxassetid://74873705394436",
["paw-print"]="rbxassetid://112218825427601",
["pc-case"]="rbxassetid://122978648019101",
["pen-line"]="rbxassetid://109108135755303",
["pen-off"]="rbxassetid://84807123119438",
["pen-tool"]="rbxassetid://106145404953445",pen=
"rbxassetid://72037878096321",
["pencil-line"]="rbxassetid://88392917053533",
["pencil-off"]="rbxassetid://103330927652832",
["pencil-ruler"]="rbxassetid://110120288284597",pencil=
"rbxassetid://137986121120732",pentagon=
"rbxassetid://79184802179890",percent=
"rbxassetid://130155041032013",
["person-standing"]="rbxassetid://125020872044147",
["philippine-peso"]="rbxassetid://91173798254675",
["phone-call"]="rbxassetid://70555587592860",
["phone-forwarded"]="rbxassetid://113269614319737",
["phone-incoming"]="rbxassetid://82863576359288",
["phone-missed"]="rbxassetid://130156165198376",
["phone-off"]="rbxassetid://133318623553383",
["phone-outgoing"]="rbxassetid://104576478735825",phone=
"rbxassetid://128804946640049",pi=
"rbxassetid://74936036243146",piano=
"rbxassetid://85008880789520",pickaxe=
"rbxassetid://105888023317688",
["picture-in-picture-2"]="rbxassetid://112803319544468",
["picture-in-picture"]="rbxassetid://80579597835123",
["piggy-bank"]="rbxassetid://79498575790721",
["pilcrow-left"]="rbxassetid://103803000849583",
["pilcrow-right"]="rbxassetid://104881733911870",pilcrow=
"rbxassetid://139512780392871",
["pill-bottle"]="rbxassetid://118394692404597",pill=
"rbxassetid://73280534813448",
["pin-off"]="rbxassetid://127696372451750",pin=
"rbxassetid://120978111007514",pipette=
"rbxassetid://133167932934404",pizza=
"rbxassetid://126964453193501",
["plane-landing"]="rbxassetid://122555692211889",
["plane-takeoff"]="rbxassetid://117179478829575",plane=
"rbxassetid://126985561580989",play=
"rbxassetid://135609604299893",
["plug-2"]="rbxassetid://97912386476366",
["plug-zap"]="rbxassetid://74506269884055",plug=
"rbxassetid://99782373064495",plus=
"rbxassetid://111774323017047",
["pocket-knife"]="rbxassetid://134075428063965",pocket=
"rbxassetid://136686762542964",podcast=
"rbxassetid://109577075549215",
["pointer-off"]="rbxassetid://95488389312794",pointer=
"rbxassetid://92615117311099",popcorn=
"rbxassetid://139446511232750",popsicle=
"rbxassetid://112696318077073",
["pound-sterling"]="rbxassetid://127482649469130",
["power-off"]="rbxassetid://118768311012214",power=
"rbxassetid://96479131758775",presentation=
"rbxassetid://106134583757890",
["printer-check"]="rbxassetid://130273549443689",printer=
"rbxassetid://76080649734247",projector=
"rbxassetid://103281856385283",proportions=
"rbxassetid://130046855997237",puzzle=
"rbxassetid://136837798892463",pyramid=
"rbxassetid://107811442374127",
["qr-code"]="rbxassetid://105329945723350",quote=
"rbxassetid://103271711590001",rabbit=
"rbxassetid://98580518804206",radar=
"rbxassetid://138528222906635",radiation=
"rbxassetid://104499586848433",radical=
"rbxassetid://132758286926047",
["radio-receiver"]="rbxassetid://129598303378835",
["radio-tower"]="rbxassetid://93958663130054",radio=
"rbxassetid://85611589536956",radius=
"rbxassetid://89814505307129",
["rail-symbol"]="rbxassetid://134295386306962",rainbow=
"rbxassetid://132488862841895",rat=
"rbxassetid://127400975953159",ratio=
"rbxassetid://126369423897295",
["receipt-cent"]="rbxassetid://91557573925201",
["receipt-euro"]="rbxassetid://94015722210295",
["receipt-indian-rupee"]="rbxassetid://89718170439990",
["receipt-japanese-yen"]="rbxassetid://132472560758851",
["receipt-pound-sterling"]="rbxassetid://73934967569625",
["receipt-russian-ruble"]="rbxassetid://105164576936853",
["receipt-swiss-franc"]="rbxassetid://72503668620116",
["receipt-text"]="rbxassetid://138483536013737",
["receipt-turkish-lira"]="rbxassetid://91950765836342",receipt=
"rbxassetid://77877895901792",
["rectangle-circle"]="rbxassetid://100642423153903",
["rectangle-ellipsis"]="rbxassetid://112919953980965",
["rectangle-goggles"]="rbxassetid://98605436666727",
["rectangle-horizontal"]="rbxassetid://90224199814966",
["rectangle-vertical"]="rbxassetid://117277050590967",recycle=
"rbxassetid://140417023381961",
["redo-2"]="rbxassetid://70451039017914",
["redo-dot"]="rbxassetid://94252981719732",redo=
"rbxassetid://116150342119054",
["refresh-ccw-dot"]="rbxassetid://106702246753270",
["refresh-ccw"]="rbxassetid://117913330389477",
["refresh-cw-off"]="rbxassetid://140179498843054",
["refresh-cw"]="rbxassetid://138133190015277",refrigerator=
"rbxassetid://102614042652753",regex=
"rbxassetid://100727200791841",
["remove-formatting"]="rbxassetid://112833162022628",
["repeat-1"]="rbxassetid://130144534857095",
["repeat-2"]="rbxassetid://85927537182704",
["repeat"]="rbxassetid://121886242955173",
["replace-all"]="rbxassetid://127862728198635",replace=
"rbxassetid://128404082279430",
["reply-all"]="rbxassetid://71723137343562",reply=
"rbxassetid://109788633497028",rewind=
"rbxassetid://95205297521988",ribbon=
"rbxassetid://94265331526851",rocket=
"rbxassetid://87412317685854",
["rocking-chair"]="rbxassetid://110420269495360",
["roller-coaster"]="rbxassetid://112426178972099",rose=
"rbxassetid://126336840238769",
["rotate-3d"]="rbxassetid://76300551576392",
["rotate-ccw-key"]="rbxassetid://74976035240976",
["rotate-ccw-square"]="rbxassetid://90515853170424",
["rotate-ccw"]="rbxassetid://110116685948665",
["rotate-cw-square"]="rbxassetid://77095448159303",
["rotate-cw"]="rbxassetid://84183336178654",
["route-off"]="rbxassetid://106350402024079",route=
"rbxassetid://89968303228953",router=
"rbxassetid://102130331994471",
["rows-2"]="rbxassetid://112556185960101",
["rows-3"]="rbxassetid://117215586961375",
["rows-4"]="rbxassetid://125646021959055",rss=
"rbxassetid://131789058984793",
["ruler-dimension-line"]="rbxassetid://70673861371412",ruler=
"rbxassetid://81432445547423",
["russian-ruble"]="rbxassetid://126357936542156",sailboat=
"rbxassetid://87110567187540",salad=
"rbxassetid://128864507821603",sandwich=
"rbxassetid://104573187458917",
["satellite-dish"]="rbxassetid://136742443888305",satellite=
"rbxassetid://134967053164645",
["saudi-riyal"]="rbxassetid://102282769104635",
["save-all"]="rbxassetid://116946975799440",
["save-off"]="rbxassetid://87085435778560",save=
"rbxassetid://126116963775616",
["scale-3d"]="rbxassetid://72414199620352",scale=
"rbxassetid://108203682317477",scaling=
"rbxassetid://122360365318466",
["scan-barcode"]="rbxassetid://96889457154761",
["scan-eye"]="rbxassetid://99244790601968",
["scan-face"]="rbxassetid://109959345069668",
["scan-heart"]="rbxassetid://106280819776142",
["scan-line"]="rbxassetid://126544908146540",
["scan-qr-code"]="rbxassetid://105409149549927",
["scan-search"]="rbxassetid://80009010551347",
["scan-text"]="rbxassetid://73702396787766",scan=
"rbxassetid://123104789658180",school=
"rbxassetid://76351530290068",
["scissors-line-dashed"]="rbxassetid://122237447974173",scissors=
"rbxassetid://118665510911274",
["screen-share-off"]="rbxassetid://107677572669805",
["screen-share"]="rbxassetid://85137895705653",
["scroll-text"]="rbxassetid://97321022666868",scroll=
"rbxassetid://74072101474951",
["search-check"]="rbxassetid://75442076191356",
["search-code"]="rbxassetid://117114794592802",
["search-slash"]="rbxassetid://96483932261041",
["search-x"]="rbxassetid://137319957522951",search=
"rbxassetid://121018724060431",section=
"rbxassetid://91732188298948",
["send-horizontal"]="rbxassetid://111734392411664",
["send-to-back"]="rbxassetid://75340312862253",send=
"rbxassetid://127751956873796",
["separator-horizontal"]="rbxassetid://84864453699927",
["separator-vertical"]="rbxassetid://84031801478581",
["server-cog"]="rbxassetid://138470287250966",
["server-crash"]="rbxassetid://132810618000212",
["server-off"]="rbxassetid://114048751507723",server=
"rbxassetid://92188766517878",
["settings-2"]="rbxassetid://135684703553372",settings=
"rbxassetid://80758916183665",shapes=
"rbxassetid://129989433311409",
["share-2"]="rbxassetid://71210767962065",share=
"rbxassetid://87340985053299",sheet=
"rbxassetid://134902122480171",shell=
"rbxassetid://140212943563599",
["shield-alert"]="rbxassetid://114995877719925",
["shield-ban"]="rbxassetid://108765041044649",
["shield-check"]="rbxassetid://87354736164608",
["shield-ellipsis"]="rbxassetid://114794739892123",
["shield-half"]="rbxassetid://117842634172647",
["shield-minus"]="rbxassetid://89965059528921",
["shield-off"]="rbxassetid://133426959132690",
["shield-plus"]="rbxassetid://100664857995498",
["shield-question-mark"]="rbxassetid://135722075265150",
["shield-user"]="rbxassetid://124832775645347",
["shield-x"]="rbxassetid://73370117343811",shield=
"rbxassetid://110987169760162",
["ship-wheel"]="rbxassetid://130797795829448",ship=
"rbxassetid://83995100553930",shirt=
"rbxassetid://106579555405966",
["shopping-bag"]="rbxassetid://71885477293226",
["shopping-basket"]="rbxassetid://138646411956433",
["shopping-cart"]="rbxassetid://128420521375441",shovel=
"rbxassetid://102465000512056",
["shower-head"]="rbxassetid://75884944024117",shredder=
"rbxassetid://122125164414463",shrimp=
"rbxassetid://102625900815307",shrink=
"rbxassetid://90953687918880",shrub=
"rbxassetid://127326280714343",shuffle=
"rbxassetid://132382786975101",sigma=
"rbxassetid://126884244870899",
["signal-high"]="rbxassetid://130436670012270",
["signal-low"]="rbxassetid://73674683500458",
["signal-medium"]="rbxassetid://125003021367019",
["signal-zero"]="rbxassetid://130045332414754",signal=
"rbxassetid://78424889355261",signature=
"rbxassetid://114402748013000",
["signpost-big"]="rbxassetid://115780185675001",signpost=
"rbxassetid://106584743791433",siren=
"rbxassetid://134210267818039",
["skip-back"]="rbxassetid://70466132711334",
["skip-forward"]="rbxassetid://124844823753990",skull=
"rbxassetid://137726256442333",slack=
"rbxassetid://96089719516736",slash=
"rbxassetid://117792185664263",slice=
"rbxassetid://95810504278179",
["sliders-horizontal"]="rbxassetid://85538382643347",
["sliders-vertical"]="rbxassetid://101190569086853",
["smartphone-charging"]="rbxassetid://102837532613995",
["smartphone-nfc"]="rbxassetid://82326425754446",smartphone=
"rbxassetid://96623008834511",
["smile-plus"]="rbxassetid://131981881472144",smile=
"rbxassetid://105880397565283",snail=
"rbxassetid://70904536548363",snowflake=
"rbxassetid://101235206534566",
["soap-dispenser-droplet"]="rbxassetid://77258480479465",sofa=
"rbxassetid://114427687218324",
["solar-panel"]="rbxassetid://132448188047921",soup=
"rbxassetid://115092551871618",space=
"rbxassetid://87072088914178",spade=
"rbxassetid://131444449466462",sparkle=
"rbxassetid://111044800239623",sparkles=
"rbxassetid://138635884129147",speaker=
"rbxassetid://96227183003618",speech=
"rbxassetid://87013139446349",
["spell-check-2"]="rbxassetid://81556731785534",
["spell-check"]="rbxassetid://91913483031334",
["spline-pointer"]="rbxassetid://84842840956804",spline=
"rbxassetid://129406685807412",split=
"rbxassetid://105112438805988",spool=
"rbxassetid://124541981347743",spotlight=
"rbxassetid://77571742539344",
["spray-can"]="rbxassetid://128372039366326",sprout=
"rbxassetid://100091687832508",
["square-activity"]="rbxassetid://89496630185293",
["square-arrow-down-left"]="rbxassetid://108194680296901",
["square-arrow-down-right"]="rbxassetid://99403846801050",
["square-arrow-down"]="rbxassetid://135962519626588",
["square-arrow-left"]="rbxassetid://111671474549238",
["square-arrow-out-down-left"]="rbxassetid://125714881756353",
["square-arrow-out-down-right"]="rbxassetid://89971003001390",
["square-arrow-out-up-left"]="rbxassetid://103759986579087",
["square-arrow-out-up-right"]="rbxassetid://91221896066807",
["square-arrow-right"]="rbxassetid://113920471701361",
["square-arrow-up-left"]="rbxassetid://112424670290693",
["square-arrow-up-right"]="rbxassetid://76602291406940",
["square-arrow-up"]="rbxassetid://106998604646718",
["square-asterisk"]="rbxassetid://89186832353625",
["square-bottom-dashed-scissors"]="rbxassetid://79076980104803",
["square-chart-gantt"]="rbxassetid://104034017316411",
["square-check-big"]="rbxassetid://115320390907184",
["square-check"]="rbxassetid://134682053539509",
["square-chevron-down"]="rbxassetid://91032307924592",
["square-chevron-left"]="rbxassetid://73143404829510",
["square-chevron-right"]="rbxassetid://90612077729930",
["square-chevron-up"]="rbxassetid://85565910197337",
["square-code"]="rbxassetid://81604576616881",
["square-dashed-bottom-code"]="rbxassetid://100354801563230",
["square-dashed-bottom"]="rbxassetid://101102319625624",
["square-dashed-kanban"]="rbxassetid://90388067649847",
["square-dashed-mouse-pointer"]="rbxassetid://121016142178467",
["square-dashed-top-solid"]="rbxassetid://117157577548540",
["square-dashed"]="rbxassetid://136905537847606",
["square-divide"]="rbxassetid://99894657101970",
["square-dot"]="rbxassetid://116613421354866",
["square-equal"]="rbxassetid://110283363706707",
["square-function"]="rbxassetid://86075219551088",
["square-kanban"]="rbxassetid://114537101260131",
["square-library"]="rbxassetid://73810931222081",
["square-m"]="rbxassetid://117662700410577",
["square-menu"]="rbxassetid://104067089444415",
["square-minus"]="rbxassetid://116764432015770",
["square-mouse-pointer"]="rbxassetid://76141850603920",
["square-parking-off"]="rbxassetid://100857293535141",
["square-parking"]="rbxassetid://133116656122387",
["square-pause"]="rbxassetid://86608552787615",
["square-pen"]="rbxassetid://120239476110475",
["square-percent"]="rbxassetid://87111930314567",
["square-pi"]="rbxassetid://75383328781618",
["square-pilcrow"]="rbxassetid://131854284699367",
["square-play"]="rbxassetid://108186325238481",
["square-plus"]="rbxassetid://114713264461873",
["square-power"]="rbxassetid://129240437805187",
["square-radical"]="rbxassetid://132645931868292",
["square-round-corner"]="rbxassetid://104592745113567",
["square-scissors"]="rbxassetid://110601255612411",
["square-sigma"]="rbxassetid://113231244246816",
["square-slash"]="rbxassetid://105477013908757",
["square-split-horizontal"]="rbxassetid://76095370148660",
["square-split-vertical"]="rbxassetid://88589192032058",
["square-square"]="rbxassetid://136555087357875",
["square-stack"]="rbxassetid://100463396619394",
["square-star"]="rbxassetid://94506958703720",
["square-stop"]="rbxassetid://80018708472943",
["square-terminal"]="rbxassetid://83969264476798",
["square-user-round"]="rbxassetid://86484997229302",
["square-user"]="rbxassetid://70771214183445",
["square-x"]="rbxassetid://125136183850190",square=
"rbxassetid://86304921356806",
["squares-exclude"]="rbxassetid://102345385822324",
["squares-intersect"]="rbxassetid://120869602570119",
["squares-subtract"]="rbxassetid://131484650948795",
["squares-unite"]="rbxassetid://96673080107843",
["squircle-dashed"]="rbxassetid://129936702532522",squircle=
"rbxassetid://82426632573807",squirrel=
"rbxassetid://112864252085343",stamp=
"rbxassetid://92370779813368",
["star-half"]="rbxassetid://117449275562979",
["star-off"]="rbxassetid://75742832732503",star=
"rbxassetid://136141469398409",
["step-back"]="rbxassetid://108672750005121",
["step-forward"]="rbxassetid://126131872136145",stethoscope=
"rbxassetid://122331031702148",sticker=
"rbxassetid://79938203791608",
["sticky-note"]="rbxassetid://111894074643919",store=
"rbxassetid://90338129673705",
["stretch-horizontal"]="rbxassetid://87665042192343",
["stretch-vertical"]="rbxassetid://95265463417122",strikethrough=
"rbxassetid://103417324549613",subscript=
"rbxassetid://74553514785183",
["sun-dim"]="rbxassetid://129141645592715",
["sun-medium"]="rbxassetid://130278807964710",
["sun-moon"]="rbxassetid://75752898854559",
["sun-snow"]="rbxassetid://112791898014579",sun=
"rbxassetid://110150589884127",sunrise=
"rbxassetid://134705665494098",sunset=
"rbxassetid://75904872203588",superscript=
"rbxassetid://96887696590118",
["swatch-book"]="rbxassetid://126786244872453",
["swiss-franc"]="rbxassetid://113497920041625",
["switch-camera"]="rbxassetid://76841154349737",sword=
"rbxassetid://124448418211665",swords=
"rbxassetid://81872698913435",syringe=
"rbxassetid://123891270479254",
["table-2"]="rbxassetid://95751552281545",
["table-cells-merge"]="rbxassetid://95363715175258",
["table-cells-split"]="rbxassetid://114799086088649",
["table-columns-split"]="rbxassetid://111011625447949",
["table-of-contents"]="rbxassetid://135044763275414",
["table-properties"]="rbxassetid://125062886015372",
["table-rows-split"]="rbxassetid://96443733673997",table=
"rbxassetid://109109148250737",
["tablet-smartphone"]="rbxassetid://133680859813404",tablet=
"rbxassetid://128403991264386",tablets=
"rbxassetid://80835787970735",tag=
"rbxassetid://129104970103940",tags=
"rbxassetid://107179263080798",
["tally-1"]="rbxassetid://115301298241643",
["tally-2"]="rbxassetid://110363186864027",
["tally-3"]="rbxassetid://97655344572540",
["tally-4"]="rbxassetid://102633494371890",
["tally-5"]="rbxassetid://88031817475886",tangent=
"rbxassetid://123263132981724",target=
"rbxassetid://87563802520297",telescope=
"rbxassetid://91755049143647",
["tent-tree"]="rbxassetid://76698322463977",tent=
"rbxassetid://109779587826330",terminal=
"rbxassetid://106783148545356",
["test-tube-diagonal"]="rbxassetid://75662704378840",
["test-tube"]="rbxassetid://98801015650164",
["test-tubes"]="rbxassetid://92555361447433",
["text-align-center"]="rbxassetid://84051028246390",
["text-align-end"]="rbxassetid://130041738343555",
["text-align-justify"]="rbxassetid://80279880143030",
["text-align-start"]="rbxassetid://134489585487649",
["text-cursor-input"]="rbxassetid://107551944047171",
["text-cursor"]="rbxassetid://115984654447300",
["text-initial"]="rbxassetid://129458097472087",
["text-quote"]="rbxassetid://139278366448736",
["text-search"]="rbxassetid://92345384671606",
["text-select"]="rbxassetid://117087320884956",
["text-wrap"]="rbxassetid://114804318314018",theater=
"rbxassetid://108558145549163",
["thermometer-snowflake"]="rbxassetid://121876188028425",
["thermometer-sun"]="rbxassetid://106693240074310",thermometer=
"rbxassetid://106546011492311",
["thumbs-down"]="rbxassetid://87794009914015",
["thumbs-up"]="rbxassetid://111137070767020",
["ticket-check"]="rbxassetid://105428777212507",
["ticket-minus"]="rbxassetid://78966299769328",
["ticket-percent"]="rbxassetid://80834774406405",
["ticket-plus"]="rbxassetid://110086734392189",
["ticket-slash"]="rbxassetid://89045681172265",
["ticket-x"]="rbxassetid://88674114109926",ticket=
"rbxassetid://126527071492145",
["tickets-plane"]="rbxassetid://100367018248695",tickets=
"rbxassetid://135268612687833",
["timer-off"]="rbxassetid://110916370767271",
["timer-reset"]="rbxassetid://110052125369932",timer=
"rbxassetid://85473888890506",
["toggle-left"]="rbxassetid://85887872573050",
["toggle-right"]="rbxassetid://90411952142550",toilet=
"rbxassetid://80930782432931",
["tool-case"]="rbxassetid://87533537832522",tornado=
"rbxassetid://88358291515768",torus=
"rbxassetid://70855707283051",
["touchpad-off"]="rbxassetid://78784008075456",touchpad=
"rbxassetid://74882354908014",
["tower-control"]="rbxassetid://95937619060532",
["toy-brick"]="rbxassetid://86293483924633",tractor=
"rbxassetid://103376704722051",
["traffic-cone"]="rbxassetid://74110220470369",
["train-front-tunnel"]="rbxassetid://105194827005114",
["train-front"]="rbxassetid://125237934215370",
["train-track"]="rbxassetid://77451032453723",
["tram-front"]="rbxassetid://93315182364998",transgender=
"rbxassetid://135530817673639",
["trash-2"]="rbxassetid://109843431391323",trash=
"rbxassetid://106723740584310",
["tree-deciduous"]="rbxassetid://123124389219004",
["tree-palm"]="rbxassetid://103846705893963",
["tree-pine"]="rbxassetid://124662547202594",trees=
"rbxassetid://121203841375919",trello=
"rbxassetid://130987241149527",
["trending-down"]="rbxassetid://139309232226438",
["trending-up-down"]="rbxassetid://85083293981691",
["trending-up"]="rbxassetid://81819858538839",
["triangle-alert"]="rbxassetid://125920361880643",
["triangle-dashed"]="rbxassetid://124324079103935",
["triangle-right"]="rbxassetid://116930791412791",triangle=
"rbxassetid://126330486745540",trophy=
"rbxassetid://131545003268773",
["truck-electric"]="rbxassetid://111873446387359",truck=
"rbxassetid://86662707764771",
["turkish-lira"]="rbxassetid://114589876174070",turntable=
"rbxassetid://129870346487856",turtle=
"rbxassetid://118295081560334",
["tv-minimal-play"]="rbxassetid://99201833426972",
["tv-minimal"]="rbxassetid://100382201729427",tv=
"rbxassetid://135687724791776",twitch=
"rbxassetid://71383308134888",twitter=
"rbxassetid://88791703276842",
["type-outline"]="rbxassetid://80108627791690",type=
"rbxassetid://133543553793564",
["umbrella-off"]="rbxassetid://72395143739955",umbrella=
"rbxassetid://127502210274589",underline=
"rbxassetid://123709229216544",
["undo-2"]="rbxassetid://113885292059932",
["undo-dot"]="rbxassetid://132055277744844",undo=
"rbxassetid://111258459077271",
["unfold-horizontal"]="rbxassetid://117128358526398",
["unfold-vertical"]="rbxassetid://116593025265499",ungroup=
"rbxassetid://106674800451003",university=
"rbxassetid://84652528263642",
["unlink-2"]="rbxassetid://128131898892572",unlink=
"rbxassetid://139835795227752",unplug=
"rbxassetid://90171381619874",upload=
"rbxassetid://138212042425501",usb=
"rbxassetid://117230058949613",
["user-check"]="rbxassetid://81775205032725",
["user-cog"]="rbxassetid://92795491530865",
["user-lock"]="rbxassetid://78892639693821",
["user-minus"]="rbxassetid://126976941957511",
["user-pen"]="rbxassetid://87445472574836",
["user-plus"]="rbxassetid://118514469915884",
["user-round-check"]="rbxassetid://118794737621941",
["user-round-cog"]="rbxassetid://78239503290053",
["user-round-minus"]="rbxassetid://98944176636447",
["user-round-pen"]="rbxassetid://108155244324878",
["user-round-plus"]="rbxassetid://113301899567470",
["user-round-search"]="rbxassetid://71565774381870",
["user-round-x"]="rbxassetid://122367980560930",
["user-round"]="rbxassetid://136485052187963",
["user-search"]="rbxassetid://101335649828115",
["user-star"]="rbxassetid://98777846316000",
["user-x"]="rbxassetid://139748155894754",user=
"rbxassetid://81589895647169",
["users-round"]="rbxassetid://103005444008339",users=
"rbxassetid://115398113982385",
["utensils-crossed"]="rbxassetid://109520762270383",utensils=
"rbxassetid://139952569804235",
["utility-pole"]="rbxassetid://101965541238242",variable=
"rbxassetid://104743088438151",vault=
"rbxassetid://108049164599845",
["vector-square"]="rbxassetid://86713728565344",vegan=
"rbxassetid://119489190688082",
["venetian-mask"]="rbxassetid://102636443033920",
["venus-and-mars"]="rbxassetid://120227752103771",venus=
"rbxassetid://82891342220859",
["vibrate-off"]="rbxassetid://113446447326246",vibrate=
"rbxassetid://108330910738733",
["video-off"]="rbxassetid://132239189859305",video=
"rbxassetid://107587444636945",videotape=
"rbxassetid://114816894323398",view=
"rbxassetid://118717253976805",voicemail=
"rbxassetid://134313454010227",volleyball=
"rbxassetid://83889351124153",
["volume-1"]="rbxassetid://98514588731639",
["volume-2"]="rbxassetid://89344380902620",
["volume-off"]="rbxassetid://103047478058767",
["volume-x"]="rbxassetid://139252359189540",volume=
"rbxassetid://103236289817396",vote=
"rbxassetid://89409762851246",
["wallet-cards"]="rbxassetid://129728715308337",
["wallet-minimal"]="rbxassetid://137800448816116",wallet=
"rbxassetid://132331555762628",wallpaper=
"rbxassetid://74682121235494",
["wand-sparkles"]="rbxassetid://82546429942392",wand=
"rbxassetid://114580617777835",warehouse=
"rbxassetid://78388887451080",
["washing-machine"]="rbxassetid://104194127573858",watch=
"rbxassetid://130544621618405",
["waves-ladder"]="rbxassetid://101808619355514",waves=
"rbxassetid://96340135183647",waypoints=
"rbxassetid://102450133666017",webcam=
"rbxassetid://104148487911129",
["webhook-off"]="rbxassetid://96370548093471",webhook=
"rbxassetid://112812457747322",weight=
"rbxassetid://103860559844854",
["wheat-off"]="rbxassetid://133294844612307",wheat=
"rbxassetid://85261952080359",
["whole-word"]="rbxassetid://90111083954485",
["wifi-cog"]="rbxassetid://110500263326209",
["wifi-high"]="rbxassetid://81954601342139",
["wifi-low"]="rbxassetid://138217335635913",
["wifi-off"]="rbxassetid://74113634330106",
["wifi-pen"]="rbxassetid://91290205064712",
["wifi-sync"]="rbxassetid://84043971055177",
["wifi-zero"]="rbxassetid://124286465246123",wifi=
"rbxassetid://104669375183960",
["wind-arrow-down"]="rbxassetid://127753987414870",wind=
"rbxassetid://114551690399915",
["wine-off"]="rbxassetid://108294164302317",wine=
"rbxassetid://115743721332829",workflow=
"rbxassetid://99186544029189",worm=
"rbxassetid://115752311548091",wrench=
"rbxassetid://112148279212860",x=
"rbxassetid://110786993356448",youtube=
"rbxassetid://123663668456341",
["zap-off"]="rbxassetid://81385483183652",zap=
"rbxassetid://130551565616516",
["zoom-in"]="rbxassetid://127956924984803",
["zoom-out"]="rbxassetid://108334162607319",balloon=
"rbxassetid://97489111621526",
["beef-off"]="rbxassetid://99869959725200",
["book-search"]="rbxassetid://132585409504950",calendars=
"rbxassetid://130944763042289",
["cannabis-off"]="rbxassetid://101938500363812",
["cctv-off"]="rbxassetid://75925370187295",cigarette=
"rbxassetid://137149549886852",
["circle-pile"]="rbxassetid://116353155251541",
["cloud-backup"]="rbxassetid://111649579696132",
["cloud-sync"]="rbxassetid://79393911188593",
["database-search"]="rbxassetid://92017137080138",ellipse=
"rbxassetid://71559658267482",
["fingerprint-pattern"]="rbxassetid://80934710831288",
["fishing-hook"]="rbxassetid://121038780855899",
["fishing-rod"]="rbxassetid://71754848048049",form=
"rbxassetid://72999643971000",
["git-merge-conflict"]="rbxassetid://85677801675703",
["globe-off"]="rbxassetid://77775243585824",
["globe-x"]="rbxassetid://109268097029296",hd=
"rbxassetid://71682790698278",image=
"rbxassetid://112751259236831",
["layers-plus"]="rbxassetid://77587765623057",
["lens-concave"]="rbxassetid://94819631937027",
["lens-convex"]="rbxassetid://74736504195474",
["line-dot-right-horizontal"]="rbxassetid://104718593155221",
["line-style"]="rbxassetid://90176717785772",
["map-pin-search"]="rbxassetid://89065012915078",
["message-circle-check"]="rbxassetid://132772297689418",
["message-square-check"]="rbxassetid://125789987055668",metronome=
"rbxassetid://101991829345965",
["mirror-rectangular"]="rbxassetid://109046769760336",
["mirror-round"]="rbxassetid://121534049429097",
["mouse-left"]="rbxassetid://99144293708743",
["mouse-right"]="rbxassetid://88331710212594",
["printer-x"]="rbxassetid://103002721801548",
["radio-off"]="rbxassetid://80359258046586",road=
"rbxassetid://120251329173530",scooter=
"rbxassetid://100035452787934",
["search-alert"]="rbxassetid://127597984617505",
["shelving-unit"]="rbxassetid://80116568514793",
["shield-cog-corner"]="rbxassetid://111694066132698",
["shield-cog"]="rbxassetid://129235695057857",
["sport-shoe"]="rbxassetid://120495992692630",
["square-arrow-right-enter"]="rbxassetid://138867831495334",
["square-arrow-right-exit"]="rbxassetid://133688575845430",
["square-centerline-dashed-horizontal"]="rbxassetid://77780104374341",
["square-centerline-dashed-vertical"]="rbxassetid://107878435803525",stone=
"rbxassetid://135161057497830",toolbox=
"rbxassetid://85341033903792",
["towel-rack"]="rbxassetid://125223915620991",
["user-key"]="rbxassetid://105403041782190",
["user-round-key"]="rbxassetid://124547549008939",van=
"rbxassetid://122066377022942",
["waves-arrow-down"]="rbxassetid://129215220911792",
["waves-arrow-up"]="rbxassetid://102314705716217",
["weight-tilde"]="rbxassetid://112081212176951",
["x-line-top"]="rbxassetid://140592656289509",
["zodiac-aquarius"]="rbxassetid://74560047770362",
["zodiac-aries"]="rbxassetid://73255859670234",
["zodiac-cancer"]="rbxassetid://131985162532947",
["zodiac-capricorn"]="rbxassetid://97859568140652",
["zodiac-gemini"]="rbxassetid://80997588122992",
["zodiac-leo"]="rbxassetid://75509406718106",
["zodiac-libra"]="rbxassetid://113222735060218",
["zodiac-ophiuchus"]="rbxassetid://129180108892480",
["zodiac-pisces"]="rbxassetid://95845819440327",
["zodiac-sagittarius"]="rbxassetid://82651026742181",
["zodiac-scorpio"]="rbxassetid://113640924054631",
["zodiac-taurus"]="rbxassetid://123053219704400",
["zodiac-virgo"]="rbxassetid://99462994613661",
}end function a.c()


local b={
IconsType="lucide",

New=nil,
IconThemeTag=nil,

Icons={lucide=a.load'b'},
}

local function parseIconString(c)
if type(c)=="string"then
local d=c:find":"
if d then
local e=c:sub(1,d-1)
local f=c:sub(d+1)
return e,f
end
end
return nil,c
end

function b.AddIcons(c,d)
if type(c)~="string"or type(d)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not b.Icons[c]then
b.Icons[c]={
Icons={},
Spritesheets={},
}
end

for e,f in pairs(d)do
if type(f)=="number"or(type(f)=="string"and f:match"^rbxassetid://")then
local g=f
if type(f)=="number"then
g="rbxassetid://"..tostring(f)
end

b.Icons[c].Icons[e]={
Image=g,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil,
}
b.Icons[c].Spritesheets[g]=g
elseif type(f)=="table"then
if f.Image and f.ImageRectSize and f.ImageRectPosition then
local g=f.Image
if type(g)=="number"then
g="rbxassetid://"..tostring(g)
end

b.Icons[c].Icons[e]={
Image=g,
ImageRectSize=f.ImageRectSize,
ImageRectPosition=f.ImageRectPosition,
Parts=f.Parts,
}

if not b.Icons[c].Spritesheets[g]then
b.Icons[c].Spritesheets[g]=g
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..e.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..e.."': "..type(f))
end
end
end

function b.SetIconsType(c)
b.IconsType=c
end

function b.Init(c,d)
b.New=c
b.IconThemeTag=d

return b
end

function b.Icon(c,d,e)
e=e~=false
local f,g=parseIconString(c)

local h=f or d or b.IconsType
local i=g

local j=b.Icons[h]

if j and j.Icons and j.Icons[i]then
return{
j.Spritesheets[tostring(j.Icons[i].Image)],
j.Icons[i],
}
elseif j and j[i]and string.find(j[i],"rbxassetid://")then
return e
and{
j[i],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)},
}
or j[i]
end
return nil
end

function b.GetIcon(c,d)
return b.Icon(c,d,false)
end

function b.Icon2(c,d,e)
return b.Icon(c,d,true)
end

function b.Image(c)
local d={
Icon=c.Icon or nil,
Type=c.Type,
Colors=c.Colors or{(b.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},
Size=c.Size or UDim2.new(0,24,0,24),

IconFrame=nil,
}

local e={}

for f,g in next,d.Colors do
e[f]={
ThemeTag=typeof(g)=="string"and g,
Color=typeof(g)=="Color3"and g,
}
end

local f=b.Icon2(d.Icon,d.Type)
local g=typeof(f)=="string"and string.find(f,"rbxassetid://")

if b.New then
local h=b.New

local i=h("ImageLabel",{
Size=d.Size,
BackgroundTransparency=1,
ImageColor3=e[1].Color or nil,
ThemeTag=e[1].ThemeTag and{
ImageColor3=e[1].ThemeTag,
},
Image=g and f or f[1],
ImageRectSize=g and nil or f[2].ImageRectSize,
ImageRectOffset=g and nil or f[2].ImageRectPosition,
})

if not g and f[2].Parts then
for j,k in next,f[2].Parts do
local l=b.Icon(k,d.Type)

h("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=e[1+j].Color or nil,
ThemeTag=e[1+j].ThemeTag and{
ImageColor3=e[1+j].ThemeTag,
},
Image=l[1],
ImageRectSize=l[2].ImageRectSize,
ImageRectOffset=l[2].ImageRectPosition,
Parent=i,
})
end
end

d.IconFrame=i
else
local h=Instance.new"ImageLabel"
h.Size=d.Size
h.BackgroundTransparency=1
h.ImageColor3=e[1].Color
h.Image=g and f or f[1]
h.ImageRectSize=g and nil or f[2].ImageRectSize
h.ImageRectOffset=g and nil or f[2].ImageRectPosition

if not g and f[2].Parts then
for i,j in next,f[2].Parts do
local k=b.Icon(j,d.Type)

local l=Instance.New"ImageLabel"
l.Size=UDim2.new(1,0,1,0)
l.BackgroundTransparency=1
l.ImageColor3=e[1+i].Color
l.Image=k[1]
l.ImageRectSize=k[2].ImageRectSize
l.ImageRectOffset=k[2].ImageRectPosition
l.Parent=h
end
end

d.IconFrame=h
end

return d
end

return b end function a.d()

return function(b)
return{


Primary="Icon",
Secondary="Primary",
BannerBackground="Background",
BannerMuted="Text",
StatusBackground="ElementBackground",
StatusText="Primary",
Divider="Text",

White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),

Dialog="Accent",

Background="Accent",
BackgroundTransparency=0,
Hover="Text",

PanelBackground="White",
PanelBackgroundTransparency=0.95,

WindowBackground="Background",

WindowShadow="Black",


WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",


WindowSearchBarBackground="Dialog",

TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=0.97,
TabBackgroundActive="Hover",
TabBackgroundActiveTransparency=0.93,
TabText="Text",
TabTextTransparency=0.3,
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.75,
TabBorder="White",

ElementBackground="Text",
ElementBackgroundTransparency=0.93,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",

PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",

DialogBackground="Dialog",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",

Toggle="Button",
ToggleOff="ElementBackground",
ToggleBar="White",

Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=0.75,

SliderIcon="Icon",

Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",

ProgressBar="Primary",
ProgressBarTrack="Text",
ProgressBarTrackTransparency=0.9,
ProgressBarText="Text",

Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",

TabSectionIcon="Icon",

SectionIcon="Icon",

SectionExpandIcon="Icon",
SectionExpandIconTransparency=0.4,
SectionBox="Text",
SectionBoxTransparency=0.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=0.75,
SectionBoxBackground="Text",
SectionBoxBackgroundTransparency=0.97,

SearchBarBorder="White",
SearchBarBorderTransparency=0.75,

Notification="Background",
Notification2="White",
Notification2Transparency=0.92,
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=0.4,
NotificationDuration="White",
NotificationDurationTransparency=0.95,
NotificationBorder="White",
NotificationBorderTransparency=0.75,

DropdownTabBorder="White",
DropdownTabBackground="ElementBackground",
DropdownBackground="Background",

LabelBackground="White",
LabelBackgroundTransparency=0.95,

ViewportBackground="ElementBackground",
ViewportBackgroundTransparency="ElementBackgroundTransparency",
}
end end function a.e()

local b=(cloneref or clonereference or function(b)
return b
end)

local c=b(game:GetService"RunService")
local d=b(game:GetService"UserInputService")
local e=b(game:GetService"TweenService")
local f=b(game:GetService"LocalizationService")
local g=b(game:GetService"HttpService")

local h=a.load'a'local i=

c.Heartbeat



local j=a.load'c'

j.SetIconsType"lucide"

local k

local l
l={
Font="rbxasset://fonts/families/BuilderSans.json",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=j,
Signals={},
Objects={},
LocalizationObjects={},
UIScale=1,
FontObjects={},
Language=string.match(f.SystemLocaleId,"^[a-z]+"),
Request=nil,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,





















ThemeChangeCallbacks={},
}

function l.Init(m)
k=m
l.Destroyed=false

l.ThemeFallbacks=a.load'd'(l)

l.UIScale=m.UIScale

h:Init(l)
end

function l.AddSignal(m,n)
local o=m:Connect(n)
table.insert(l.Signals,o)
return o
end

function l.ReleaseSignal(m)
if not m then return end
m:Disconnect()
local n=table.find(l.Signals,m)
if n then table.remove(l.Signals,n)end
end


l.Tasks={}
l.ActiveTweens=setmetatable({},{__mode="k"})
l.AnimationSpeed=1
l.ReducedMotion=false
l.Destroyed=false
function l.Spawn(m,...)
local n=table.pack(...)
local o
o=task.defer(function()
if not l.Destroyed then
local p,q=pcall(m,table.unpack(n,1,n.n))
l.Tasks[o]=nil
if not p then warn('[Huss Hub task] '..tostring(q))end
end
end)
l.Tasks[o]=true
return o
end
function l.Delay(m,n)
local o
o=task.delay(m,function()
l.Tasks[o]=nil
if not l.Destroyed then n()end
end)
l.Tasks[o]=true
return o
end
function l.DisconnectAll()
l.Destroyed=true
for m=#l.Signals,1,-1 do
l.Signals[m]:Disconnect();l.Signals[m]=nil
end
for m in pairs(l.Tasks)do pcall(task.cancel,m)end
table.clear(l.Tasks)
for m,n in pairs(l.ActiveTweens)do
for o,p in pairs(n)do p:Cancel()end
end
table.clear(l.ActiveTweens)
table.clear(l.Objects)
table.clear(l.FontObjects)
table.clear(l.LocalizationObjects)
table.clear(l.ThemeChangeCallbacks)
end

function l.SafeCallback(m,...)
if not m then
return
end

local n,o=pcall(m,...)
if not n then
if k and k.Window and k.Window.Debug then local
p, q=o:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..o)

return k:Notify{
Title="DEBUG Mode: Error",
Content=not q and o or o:sub(q+1),
Duration=8,
}
end
end
end

function l.Gradient(m,n)
if k and k.Gradient then
return k:Gradient(m,n)
end

local o={}
local p={}

for q,r in next,m do
local s=tonumber(q)
if s then
s=math.clamp(s/100,0,1)
table.insert(o,ColorSequenceKeypoint.new(s,r.Color))
table.insert(p,NumberSequenceKeypoint.new(s,r.Transparency or 0))
end
end

table.sort(o,function(q,r)
return q.Time<r.Time
end)
table.sort(p,function(q,r)
return q.Time<r.Time
end)

if#o<2 then
error"ColorSequence requires at least 2 keypoints"
end

local q={
Color=ColorSequence.new(o),
Transparency=NumberSequence.new(p),
}

if n then
for r,s in pairs(n)do
q[r]=s
end
end

return q
end

function l.SetTheme(m)
local n=l.Theme
l.Theme=m
l.UpdateTheme(nil,false)

for o,p in next,l.ThemeChangeCallbacks do
l.SafeCallback(p,m,n)
end
end

function l.AddFontObject(m)
table.insert(l.FontObjects,m)
m.FontFace=Font.new(l.Font,m.FontFace.Weight,m.FontFace.Style)
end

function l.UpdateFont(m)
l.Font=m
for n,o in next,l.FontObjects do
o.FontFace=Font.new(m,o.FontFace.Weight,o.FontFace.Style)
end
end

function l.GetThemeProperty(m,n)
local function getValue(o,p)
local q=p[o]

if q==nil then
return nil
end

if typeof(q)=="string"and string.sub(q,1,1)=="#"then
return Color3.fromHex(q)
end

if typeof(q)=="Color3"then
return q
end

if typeof(q)=="number"then
return q
end

if typeof(q)=="table"and q.Color and q.Transparency then
return q
end

if typeof(q)=="function"then
return q(p)
end

return q
end

local o=getValue(m,n)
if o~=nil then
if typeof(o)=="string"and string.sub(o,1,1)~="#"then
local p=l.GetThemeProperty(o,n)
if p~=nil then
return p
end
else
return o
end
end

local p=l.ThemeFallbacks[m]
if p~=nil then
if typeof(p)=="string"and string.sub(p,1,1)~="#"then
return l.GetThemeProperty(p,n)
else
return getValue(m,{[m]=p})
end
end

o=getValue(m,l.Themes.Dark)
if o~=nil then
if typeof(o)=="string"and string.sub(o,1,1)~="#"then
local q=l.GetThemeProperty(o,l.Themes.Dark)
if q~=nil then
return q
end
else
return o
end
end

if p~=nil then
if typeof(p)=="string"and string.sub(p,1,1)~="#"then
return l.GetThemeProperty(p,l.Themes.Dark)
else
return getValue(m,{[m]=p})
end
end

return nil
end

function l.AddThemeObject(m,n,o)
if l.Objects[m]then
for p,q in pairs(n)do
l.Objects[m].Properties[p]=q
end
else
l.Objects[m]={Object=m,Properties=n}
end

if not o then
l.UpdateTheme(m,false)
end
return m
end

function l.AddLangObject(m)
local n=l.LocalizationObjects[m]
if not n then
return
end

local o=n.Object

l.SetLangForObject(m)

return o
end

function l.UpdateTheme(m,n,o,p,q,r)
local function ApplyTheme(s)
for t,u in pairs(s.Properties or{})do
local v=l.GetThemeProperty(u,l.Theme)
if v~=nil then
if typeof(v)=="Color3"then
local w=s.Object:FindFirstChild"LibraryGradient"
if w then
w:Destroy()
end

if o then
l.Tween(
s.Object,
p or 0.2,
{[t]=v},
q or Enum.EasingStyle.Quint,
r or Enum.EasingDirection.Out
):Play()
elseif n then
l.Tween(s.Object,0.08,{[t]=v}):Play()
else
s.Object[t]=v
end
elseif typeof(v)=="table"and v.Color and v.Transparency then
s.Object[t]=Color3.new(1,1,1)

local w=s.Object:FindFirstChild"LibraryGradient"
if not w then
w=Instance.new"UIGradient"
w.Name="LibraryGradient"
w.Parent=s.Object
end

w.Color=v.Color
w.Transparency=v.Transparency

for x,y in pairs(v)do
if x~="Color"and x~="Transparency"and w[x]~=nil then
w[x]=y
end
end
elseif typeof(v)=="number"then
if o then
l.Tween(
s.Object,
p or 0.2,
{[t]=v},
q or Enum.EasingStyle.Quint,
r or Enum.EasingDirection.Out
):Play()
elseif n then
l.Tween(s.Object,0.08,{[t]=v}):Play()
else
s.Object[t]=v
end
end
else
local w=s.Object:FindFirstChild"LibraryGradient"
if w then
w:Destroy()
end
end
end
end

if m then
local s=l.Objects[m]
if s then
ApplyTheme(s)
end
else
for s,t in pairs(l.Objects)do
ApplyTheme(t)
end
end
end

function l.SetThemeTag(m,n,o,p,q)
l.AddThemeObject(m,n)
l.UpdateTheme(m,false,true,o,p,q)
end

function l.SetLangForObject(m)
if l.Localization and l.Localization.Enabled then
local n=l.LocalizationObjects[m]
if not n then
return
end

local o=n.Object
local p=n.TranslationId

local q=l.Localization.Translations[l.Language]
if q and q[p]then
o.Text=q[p]
else
local r=l.Localization
and l.Localization.Translations
and l.Localization.Translations.en
or nil
if r and r[p]then
o.Text=r[p]
else
o.Text="["..p.."]"
end
end
end
end

function l.ChangeTranslationKey(m,n,o)
if l.Localization and l.Localization.Enabled then
local p=string.match(o,"^"..l.Localization.Prefix.."(.+)")
if p then
for q,r in ipairs(l.LocalizationObjects)do
if r.Object==n then
r.TranslationId=p
l.SetLangForObject(q)
return
end
end

table.insert(l.LocalizationObjects,{
TranslationId=p,
Object=n,
})
l.SetLangForObject(#l.LocalizationObjects)
end
end
end

function l.UpdateLang(m)
if m then
l.Language=m
end

for n=1,#l.LocalizationObjects do
local o=l.LocalizationObjects[n]
if o.Object and o.Object.Parent~=nil then
l.SetLangForObject(n)
else
l.LocalizationObjects[n]=nil
end
end
end

function l.SetLanguage(m)
l.Language=m
l.UpdateLang()
end

function l.Icon(m,n)
local o=j.Icon2(m,nil,n~=false)
if o==nil then
return{
"",
{
ImageRectPosition=Vector2.new(0,0),
ImageRectSize=Vector2.new(0,0),
},
}
end
return o
end

function l.AddIcons(m,n)
return j.AddIcons(m,n)
end

function l.New(m,n,o)
local p=Instance.new(m)

for q,r in next,l.DefaultProperties[m]or{}do
p[q]=r
end

for q,r in next,n or{}do
if q~="ThemeTag"then
p[q]=r
end
if l.Localization and l.Localization.Enabled and q=="Text"then
local s=string.match(r,"^"..l.Localization.Prefix.."(.+)")
if s then
local t=#l.LocalizationObjects+1
l.LocalizationObjects[t]={TranslationId=s,Object=p}

l.SetLangForObject(t)
end
end
end

for q,r in next,o or{}do
r.Parent=p
end

if n and n.ThemeTag then
l.AddThemeObject(p,n.ThemeTag)
end
if n and n.FontFace then
l.AddFontObject(p)
end

if n and(n.ThemeTag or n.FontFace)then
l.AddSignal(p.Destroying,function()
l.Objects[p]=nil
for q=#l.FontObjects,1,-1 do if l.FontObjects[q]==p then table.remove(l.FontObjects,q)end end
end)
end
return p
end


function l.Tween(m,n,o,p,q,r,s,t)
local u=l.ActiveTweens[m]or{}
l.ActiveTweens[m]=u
for v in pairs(o)do
if u[v]then u[v]:Cancel()end
end
local v=l.ReducedMotion and 0 or n/math.clamp(l.AnimationSpeed,0.5,2)
local w=e:Create(m,TweenInfo.new(v,p or Enum.EasingStyle.Quart,
q or Enum.EasingDirection.Out,r or 0,s or false,t or 0),o)
for x in pairs(o)do u[x]=w end
local x
x=w.Completed:Connect(function()
x:Disconnect()
for y in pairs(o)do if u[y]==w then u[y]=nil end end
end)
return w
end








































































function l.NewRoundFrame(m,n,o,p,q,r)
return h:New(m,n,o,p,q,nil)
end

local m=l.New local n=
l.Tween

function l.SetDraggable(o)
l.CanDraggable=o
end

function l.Drag(o,p,q)
local r=k.GenerateGUID()

local s
local t=false
local u,v
local w

local x={
CanDraggable=true,
}

if not p or typeof(p)~="table"then
p={o}
end

local function update(y)
if not t or not x.CanDraggable then
return
end

local z=y.Position-u
l.Tween(o,0.02,{
Position=UDim2.new(
v.X.Scale,
v.X.Offset+z.X,
v.Y.Scale,
v.Y.Offset+z.Y
),
}):Play()
end

for y,z in pairs(p)do
l.AddSignal(z.InputBegan,function(A)
if not x.CanDraggable or t then
return
end

if
A.UserInputType==Enum.UserInputType.MouseButton1
or A.UserInputType==Enum.UserInputType.Touch
then
if k and k.CurrentInput and k.CurrentInput~=r then
return
end

k.CurrentInput=r

t=true
w=A
s=z
u=A.Position
v=o.Position

if q and typeof(q)=="function"then
q(true,s)
end
end
end)
end

l.AddSignal(d.InputChanged,function(y)
if not t then
return
end
if k.CurrentInput and k.CurrentInput~=r then
return
end

if w.UserInputType==Enum.UserInputType.MouseButton1 then
if y.UserInputType==Enum.UserInputType.MouseMovement then
update(y)
end
elseif w.UserInputType==Enum.UserInputType.Touch then
if y==w then
update(y)
end
end
end)

l.AddSignal(d.InputEnded,function(y)
if not t or k.CurrentInput~=r then
return
end

if
y==w
or(
w.UserInputType==Enum.UserInputType.MouseButton1
and y.UserInputType==Enum.UserInputType.MouseButton1
)
then
k.CurrentInput=nil
t=false
w=nil
s=nil

if q and typeof(q)=="function"then
q(false,nil)
end
end
end)

function x.Set(y,z)
x.CanDraggable=z
end

return x
end

j.Init(m,"Icon")

function l.SanitizeFilename(o)
local p=o:match"([^/]+)$"or o

p=p:gsub("%.[^%.]+$","")

p=p:gsub("[^%w%-_]","_")

if#p>50 then
p=p:sub(1,50)
end

return p
end

function l.Image(o,p,q,r,s,t,u,v)
r=r or"Temp"
p=l.SanitizeFilename(p)

local w=m("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
m("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(j.Icon2(o)or u)and{
ImageColor3=t and(v or"Icon")or nil,
}or nil,
},{
m("UICorner",{
CornerRadius=UDim.new(0,q),
}),
}),
})
if j.Icon2(o)then
w.ImageLabel:Destroy()

local x=j.Image{
Icon=o,
Size=UDim2.new(1,0,1,0),
Colors={
(t and(v or"Icon")or false),
"Button",
},
}.IconFrame
x.Parent=w
elseif string.find(o,"http")then
error"Huss Hub accepts local Roblox asset identifiers only"
elseif o==""then
w.Visible=false
else
w.ImageLabel.Image=o
end

return w
end

function l.Color3ToHSB(o)
local p,q,r=o.R,o.G,o.B
local s=math.max(p,q,r)
local t=math.min(p,q,r)
local u=s-t

local v=0
if u~=0 then
if s==p then
v=(q-r)/u%6
elseif s==q then
v=(r-p)/u+2
else
v=(p-q)/u+4
end
v=v*60
else
v=0
end

local w=(s==0)and 0 or(u/s)
local x=s

return{
h=math.floor(v+0.5),
s=w,
b=x,
}
end

function l.GetPerceivedBrightness(o)
local p=o.R
local q=o.G
local r=o.B
return 0.299*p+0.587*q+0.114*r
end

function l.GetTextColorForHSB(o,p)
local q=l.Color3ToHSB(o)local
r, s, t=q.h, q.s, q.b
if l.GetPerceivedBrightness(o)>(p or 0.5)then
return Color3.fromHSV(r/360,0,0.05)
else
return Color3.fromHSV(r/360,0,0.98)
end
end

function l.GetAverageColor(o)
local p,q,r=0,0,0
local s=o.Color.Keypoints
for t,u in ipairs(s)do

p=p+u.Value.R
q=q+u.Value.G
r=r+u.Value.B
end
local t=#s
return Color3.new(p/t,q/t,r/t)
end

function l.GenerateUniqueID(o)
return g:GenerateGUID(false)
end

function l.OnThemeChange(o,p)
if typeof(p)~="function"then
return
end

local q=g:GenerateGUID(false)
l.ThemeChangeCallbacks[q]=p

return{
Disconnect=function()
l.ThemeChangeCallbacks[q]=nil
end,
}
end

function l.AddColor(o,p,q,r)
r=math.clamp(r or 1,0,1)
if typeof(q)=="string"then
q=Color3.fromHex(q)
end

return function(s)
local t
if typeof(p)=="string"and string.sub(p,1,1)~="#"then
t=l.GetThemeProperty(p,s)
elseif typeof(p)=="string"then
t=Color3.fromHex(p)
else
t=p
end

if not t or typeof(t)~="Color3"then
return nil
end

return Color3.new(
math.clamp(t.R+q.R*r,0,1),
math.clamp(t.G+q.G*r,0,1),
math.clamp(t.B+q.B*r,0,1)
)
end
end

function l.GetElementPosition(o,p,q,r)
if type(q)~="number"or q~=math.floor(q)then
return nil,1
end






local s=#p


if s==0 or q<1 or q>s then
return nil,2
end

local function isDelimiter(t)
if t==nil then
return true
end
local u=t.__type
return u=="Divider"or u=="Space"or u=="Section"
end

if isDelimiter(p[q])then
return nil,3
end

local function calculate(t,u)
if u==1 then
return"Squircle"
end
if t==1 then
return r and"SquircleH-TL-TR"or"Squircle-TL-TR"
end
if t==u then
return r and"SquircleH-BL-BR"or"Squircle-BL-BR"
end
return"Square"
end

local t=1
local u=0

for v=1,s do
local w=p[v]
if isDelimiter(w)then
if q>=t and q<=v-1 then
local x=q-t+1
return calculate(x,u)
end
t=v+1
u=0
else
u=u+1
end
end

if q>=t and q<=s then
local v=q-t+1
return calculate(v,u)
end

return nil,4
end

return l end function a.f()

local b={}







function b.New(c,d,e)
local f={
Enabled=d.Enabled or false,
Translations=d.Translations or{},
Prefix=d.Prefix or"loc:",
DefaultLanguage=d.DefaultLanguage or"en"
}

e.Localization=f

return f
end



return b end function a.g()
local b=a.load'e'
local c=b.New
local d=b.Tween

local e={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=10,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
}

function e.Init(f)
table.clear(e.Notifications);e.NotificationIndex=0
local g={
Lower=false,
}

function g.SetLower(h)
g.Lower=h
g.Frame.Size=h and e.SizeLower or e.Size
end

g.Frame=c("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=e.Size,
Parent=f,
BackgroundTransparency=1,




},{
c("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
c("UIPadding",{
PaddingBottom=UDim.new(0,29),
}),
})
return g
end

function e.New(f)
local g={
Title=f.Title or"Notification",
Content=f.Content or nil,
Icon=f.Icon or nil,
IconThemed=f.IconThemed,
Background=f.Background,
BackgroundImageTransparency=f.BackgroundImageTransparency,
Duration=f.Duration or 5,
Buttons=f.Buttons or{},
CanClose=f.CanClose~=false,
UIElements={},
Closed=false,
}



e.NotificationIndex=e.NotificationIndex+1
e.Notifications[e.NotificationIndex]=g









local h

if g.Icon then





















h=b.Image(
g.Icon,
g.Title..":"..g.Icon,
0,
f.Window,
"Notification",
g.IconThemed
)
h.Size=UDim2.new(0,26,0,26)
h.Position=UDim2.new(0,e.UIPadding,0,e.UIPadding)

end

local j
if g.CanClose then
local k=b.Icon"x"
j=c("ImageButton",{
Image=k and k[1],
ImageRectSize=k and k[2]and k[2].ImageRectSize,
ImageRectOffset=k and k[2]and k[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-e.UIPadding,0,e.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
c("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end

local k=b.NewRoundFrame(e.UICorner,"Squircle",{
Size=UDim2.new(0,0,1,0),
ThemeTag={
ImageTransparency="NotificationDurationTransparency",
ImageColor3="NotificationDuration",
},

})

local l=c("Frame",{
Size=UDim2.new(1,g.Icon and-28-e.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
c("UIPadding",{
PaddingTop=UDim.new(0,e.UIPadding),
PaddingLeft=UDim.new(0,e.UIPadding),
PaddingRight=UDim.new(0,e.UIPadding),
PaddingBottom=UDim.new(0,e.UIPadding),
}),
c("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-e.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=15,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=g.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
}),
c("UIListLayout",{
Padding=UDim.new(0,e.UIPadding/3),
}),
})

if g.Content then
c("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,

TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=g.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=l,
})
end

local m=b.NewRoundFrame(e.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(2,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ImageTransparency=0.05,
ThemeTag={
ImageColor3="Notification",
},

},{
b.NewRoundFrame(e.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Notification2",
ImageTransparency="Notification2Transparency",
},
}),
c("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="DurationFrame",
},{






c("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true,
},{
k,
}),




}),
c("ImageLabel",{
Name="Background",
Image=g.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=g.BackgroundImageTransparency,

},{
c("UICorner",{
CornerRadius=UDim.new(0,e.UICorner),
}),
}),

l,
h,
j,
})

c('Frame',{Name='NotificationAccent',Parent=m,Size=UDim2.new(0,3,1,-24),Position=UDim2.fromOffset(0,12),ThemeTag={BackgroundColor3='Primary'}},{c('UICorner',{CornerRadius=UDim.new(1,0)})})
local n=e.NotificationIndex
local o=c("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=f.Holder,
},{
m,
})

function g.Close(p)
if not g.Closed then
g.Closed=true
d(
o,
0.28,
{Size=UDim2.new(1,0,0,-8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d(m,0.28,{Position=UDim2.new(2,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
b.Delay(b.ReducedMotion and 0 or 0.3/b.AnimationSpeed,function()
o:Destroy();e.Notifications[n]=nil
end)
end
end

b.Spawn(function()
task.wait()
d(
o,
0.28,
{Size=UDim2.new(1,0,0,m.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d(m,0.28,{Position=UDim2.new(0,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if g.Duration then
k.Size=UDim2.new(0,m.DurationFrame.AbsoluteSize.X,1,0)
d(
m.DurationFrame.Frame,
g.Duration,
{Size=UDim2.new(0,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(g.Duration)
g:Close()
end
end)

if j then
b.AddSignal(j.TextButton.MouseButton1Click,function()
g:Close()
end)
end


return g
end

return e end function a.h()



return[[
{
  "name": "huss-windui",
  "version": "0.2.0-dev",
  "main": "./dist/main.lua",
  "repository": "https://github.com/h4chub/WindUI",
  "author": "Huss Hub contributors; original WindUI by Footagesus",
  "description": "Huss Hub maintained WindUI fork",
  "license": "MIT",
  "scripts": {
    "dev": "bash build/build.sh dev $INPUT_FILE",
    "build": "bash build/build.sh build $INPUT_FILE",
    "live": "python3 -m http.server 8642",
    "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
    "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
    "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
    "updater": "python3 updater/main.py",
    "build:app": "OUTPUT_FILE=dist/huss-hub.lua bash build/build.sh dev apps/huss-hub/main.lua",
    "showcase": "OUTPUT_FILE=dist/showcase.lua bash build/build.sh dev examples/Showcase.lua"
  },
  "keywords": [
    "ui-library",
    "ui-design",
    "script",
    "script-hub",
    "exploiting"
  ],
  "devDependencies": {
    "chokidar-cli": "^3.0.0",
    "concurrently": "^9.2.0"
  }
}
]]end function a.i()




local b=(cloneref or clonereference or function(b)return b end)


local function map(c,d,e,f,g)
return(c-d)*(g-f)/(e-d)+f
end

local function viewportPointToWorld(c,d)
local e=b(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(c.X,c.Y)
return e.Origin+e.Direction*d
end

local function getOffset()
local c=b(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return map(c,0,2560,8,56)
end

return{viewportPointToWorld,getOffset}end function a.j()



local b=(cloneref or clonereference or function(b)return b end)


local c=a.load'e'
local d=c.New


local e,f=unpack(a.load'i')
local g=Instance.new("Folder",b(game:GetService"Workspace").CurrentCamera)


local function createAcrylic()
local h=d("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
d("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})

return h
end


local function createAcrylicBlur(h)
local j={}

h=h or 0.001
local k={
topLeft=Vector2.new(),
topRight=Vector2.new(),
bottomRight=Vector2.new(),
}
local l=createAcrylic()
l.Parent=g

local function updatePositions(m,n)
k.topLeft=n
k.topRight=n+Vector2.new(m.X,0)
k.bottomRight=n+m
end

local function render()
local m=b(game:GetService"Workspace").CurrentCamera
if m then
m=m.CFrame
end
local n=m
if not n then
n=CFrame.new()
end

local o=n
local p=k.topLeft
local q=k.topRight
local r=k.bottomRight

local s=e(p,h)
local t=e(q,h)
local u=e(r,h)

local v=(t-s).Magnitude
local w=(t-u).Magnitude

l.CFrame=
CFrame.fromMatrix((s+u)/2,o.XVector,o.YVector,o.ZVector)
l.Mesh.Scale=Vector3.new(v,w,0)
end

local function onChange(m)
local n=f()
local o=m.AbsoluteSize-Vector2.new(n,n)
local p=m.AbsolutePosition+Vector2.new(n/2,n/2)

updatePositions(o,p)
c.Spawn(render)
end

local function renderOnChange()
local m=b(game:GetService"Workspace").CurrentCamera
if not m then
return
end

table.insert(j,m:GetPropertyChangedSignal"CFrame":Connect(render))
table.insert(j,m:GetPropertyChangedSignal"ViewportSize":Connect(render))
table.insert(j,m:GetPropertyChangedSignal"FieldOfView":Connect(render))
c.Spawn(render)
end

c.AddSignal(l.Destroying,function()
for m,n in j do
pcall(function()
n:Disconnect()
end)
end
end)

renderOnChange()

return onChange,l
end

return function(h)
local j={}
local k,l=createAcrylicBlur(h)

local m=d("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})

c.AddSignal(m:GetPropertyChangedSignal"AbsolutePosition",function()
k(m)
end)

c.AddSignal(m:GetPropertyChangedSignal"AbsoluteSize",function()
k(m)
end)

j.AddParent=function(n)
c.AddSignal(n:GetPropertyChangedSignal"Visible",function()

end)
end

j.SetVisibility=function(n)
l.Transparency=n and 0.98 or 1
end

j.Frame=m
j.Model=l

return j
end end function a.k()


local b=a.load'e'
local c=a.load'j'

local d=b.New

return function(e)
local f={}

f.Frame=d("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{












d("UICorner",{
CornerRadius=UDim.new(0,8),
}),

d("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
d("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

d("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{










}),

d("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
d("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

d("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
d("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

d("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{










}),
})


local g

task.wait()
if e.UseAcrylic then
g=c()

g.Frame.Parent=f.Frame
f.Model=g.Model
f.AddParent=g.AddParent
f.SetVisibility=g.SetVisibility
end

return f,g
end end function a.l()



local b=(cloneref or clonereference or function(b)return b end)


local c={
AcrylicBlur=a.load'j',

AcrylicPaint=a.load'k',
}

function c.init()
local d=Instance.new"DepthOfFieldEffect"
d.FarIntensity=0
d.InFocusRadius=0.1
d.NearIntensity=1

local e={}

function c.Enable()
for f,g in pairs(e)do
g.Enabled=false
end
d.Parent=b(game:GetService"Lighting")
end

function c.Disable()
for f,g in pairs(e)do
g.Enabled=g.enabled
end
d.Parent=nil
end

local function registerDefaults()
local function register(f)
if f:IsA"DepthOfFieldEffect"then
e[f]={enabled=f.Enabled}
end
end

for f,g in pairs(b(game:GetService"Lighting"):GetChildren())do
register(g)
end

if b(game:GetService"Workspace").CurrentCamera then
for f,g in pairs(b(game:GetService"Workspace").CurrentCamera:GetChildren())do
register(g)
end
end
end

registerDefaults()
c.Enable()
end

return c end function a.m()

local b=a.load'e'
local c=b.New
local d=b.Tween




local e={
Holder=nil,

Parent=nil,
}

function e.Create(f,g,h,j,k)
local l={
UICorner=28,
UIPadding=12,

Window=h,
WindUI=j,

UIElements={},
}

if f then
l.UIPadding=0
end
if f then
l.UICorner=26
end

g=g or"Dialog"

if not f then
l.UIElements.FullScreen=c("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=e.Parent
or(h and h.UIElements and h.UIElements.Main and h.UIElements.Main.Main),
},{
c("UICorner",{
CornerRadius=UDim.new(0,h.UICorner),
}),
})
end

c("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

l.UIElements.Main=c("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3=g.."Background",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
c("UIPadding",{
PaddingTop=UDim.new(0,l.UIPadding),
PaddingLeft=UDim.new(0,l.UIPadding),
PaddingRight=UDim.new(0,l.UIPadding),
PaddingBottom=UDim.new(0,l.UIPadding),
}),
})

l.UIElements.MainContainer=b.NewRoundFrame(l.UICorner,"Squircle",{
Visible=false,

ImageTransparency=f and 0.15 or 0,
Parent=k or l.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=g.."Background",
ImageTransparency=g.."BackgroundTransparency",
},
ZIndex=9999,
},{






l.UIElements.Main,




















})

function l.Open(m)
if not f then
l.UIElements.FullScreen.Visible=true
l.UIElements.FullScreen.Active=true
end

b.Spawn(function()
l.UIElements.MainContainer.Visible=true

if not f then
d(l.UIElements.FullScreen,0.1,{BackgroundTransparency=0.65}):Play()
end
d(l.UIElements.MainContainer,0.1,{ImageTransparency=0}):Play()


b.Spawn(function()
task.wait(0.05)
l.UIElements.Main.Visible=true
end)
end)
end
function l.Close(m)
if not f then
d(l.UIElements.FullScreen,0.1,{BackgroundTransparency=1}):Play()
l.UIElements.FullScreen.Active=false
b.Spawn(function()
task.wait(0.1)
l.UIElements.FullScreen.Visible=false
end)
end
l.UIElements.Main.Visible=false

d(l.UIElements.MainContainer,0.1,{ImageTransparency=1}):Play()



b.Spawn(function()
task.wait(0.1)
if not f then
l.UIElements.FullScreen:Destroy()
else
l.UIElements.MainContainer:Destroy()
end
end)

return function()end
end


return l
end

return e end function a.n()

local b={}

local c=a.load'e'
local d=c.New
local e=c.Tween

function b.New(f,g,h,j,k,l,m,n)
j=j or"Primary"
local o=n or(not m and 10 or 999)
local p
local q=c.Icon(g)
if g and g~=""and q then
p=d("ImageLabel",{
Image=q[1],
ImageRectSize=q[2].ImageRectSize,
ImageRectOffset=q[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=j=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=j=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=j~="White"and"Icon"or nil,
},
})
end

local r=d("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=k,
BackgroundTransparency=1,
},{
c.NewRoundFrame(o,"Squircle",{
ThemeTag={
ImageColor3=j~="White"and"Button"or nil,
},
ImageColor3=j=="White"and Color3.new(1,1,1)or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=j=="Primary"and 0 or j=="White"and 0 or 0.9,
}),

c.NewRoundFrame(o,"Squircle",{



ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=j=="Secondary"and 0.95 or 1,
}),

c.NewRoundFrame(o,"Shadow-sm",{



ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",

ImageTransparency=1,
Visible=not m,
}),

c.NewRoundFrame(o,"SquircleGlass",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,1,1,1),

ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Outline",
},{













}),

c.NewRoundFrame(o,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=j~="White"and"Text"or nil,
},
ImageColor3=j=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
d("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
d("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
p,
d("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(c.Font,Enum.FontWeight.SemiBold),
Text=f or"Button",
ThemeTag={
TextColor3=(j~="Primary"and j~="White")and"Text",
},
TextColor3=j=="Primary"and Color3.new(1,1,1)
or j=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})

c.AddSignal(r.MouseEnter,function()
e(r.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
c.AddSignal(r.MouseLeave,function()
e(r.Frame,0.047,{ImageTransparency=1}):Play()
end)
c.AddSignal(r.MouseButton1Click,function()
if l then
l:Close()()
end
if h then
c.SafeCallback(h)
end
end)

return r
end

return b end function a.o()

local b={}

local c=a.load'e'
local d=c.New local e=
c.Tween


function b.new(f,g)
local h={
Title=f.Title or"Dialog",
Content=f.Content,
Icon=f.Icon,
IconThemed=f.IconThemed,
Thumbnail=f.Thumbnail,
Buttons=f.Buttons,

IconSize=22,
}

local j=a.load'm'
local k=j.Create(true,"Popup",f.WindUI.Window,f.WindUI,g)

local l=200

local m=430
if h.Thumbnail and h.Thumbnail.Image then
m=430+(l/2)
end

k.UIElements.Main.AutomaticSize="Y"
k.UIElements.Main.Size=UDim2.new(0,m,0,0)



local n

if h.Icon then
n=c.Image(
h.Icon,
h.Title..":"..h.Icon,
0,
f.WindUI.Window,
"Popup",
true,
f.IconThemed,
"PopupIcon"
)
n.Size=UDim2.new(0,h.IconSize,0,h.IconSize)
n.LayoutOrder=-1
end


local o=d("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=h.Title,
TextXAlignment="Left",
FontFace=Font.new(c.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,n and-h.IconSize-14 or 0,0,0)
})

local p=d("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
d("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
n,o
})

local q=d("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{





p,
})

local r
if h.Content and h.Content~=""then
r=d("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(c.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=h.Content,
TextSize=18,
TextTransparency=.2,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local s=d("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
d("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right"
})
})

local t
if h.Thumbnail and h.Thumbnail.Image then
local u
if h.Thumbnail.Title then
u=d("TextLabel",{
Text=h.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(c.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
t=d("ImageLabel",{
Image=h.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,l,1,0),
Parent=k.UIElements.Main,
ScaleType="Crop"
},{
u,
d("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end

d("Frame",{

Size=UDim2.new(1,t and-l or 0,1,0),
Position=UDim2.new(0,t and l or 0,0,0),
BackgroundTransparency=1,
Parent=k.UIElements.Main
},{
d("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
d("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
q,
r,
s,
d("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
})
}),
})

local u=a.load'n'.New

for v,w in next,h.Buttons do
u(w.Title,w.Icon,w.Callback,w.Variant,s,k)
end

k:Open()


return h
end

return b end function a.p()
return function(b,c)
return{
Dark={
Name="Dark",

Accent=Color3.fromHex"#18181b",
Dialog=Color3.fromHex"#1a1a1a",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#a1a1a1",
Background=Color3.fromHex"#101010",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#a1a1aa",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#0091FF",


LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,

ElementBackground=Color3.fromHex"#2A2A2C",
ElementBackgroundTransparency=0,
},

Light={
Name="Light",

Accent=Color3.fromHex"#efefef",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#ffffff",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#555555",
Background=Color3.fromHex"#FFFFFF",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

DropdownTabBackground=Color3.fromHex"#bebebe",
DropdownBackground=Color3.fromHex"#ffffff",

TabBackground=Color3.fromHex"#ffffff",
TabBackgroundHover=Color3.fromHex"#f3f3f3",
TabBackgroundHoverTransparency=0,
TabBackgroundActive=Color3.fromHex"#efefef",
TabBackgroundActiveTransparency=0,

PanelBackground=Color3.fromHex"#efefef",
PanelBackgroundTransparency=0,

LabelBackground=Color3.fromHex"#efefef",
LabelBackgroundTransparency=0,

ElementBackground=Color3.fromHex"#ffffff",
ElementBackgroundTransparency=0,
},

Rose={
Name="Rose",

Accent=Color3.fromHex"#be185d",
Dialog=Color3.fromHex"#4c0519",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#d67aa6",
Background=Color3.fromHex"#1f0308",
Button=Color3.fromHex"#e95f74",
Icon=Color3.fromHex"#fb7185",

ElementBackground=Color3.fromHex"#381E23",
ElementBackgroundTransparency=0,
},

Plant={
Name="Plant",

Accent=Color3.fromHex"#166534",
Dialog=Color3.fromHex"#052e16",

Text=Color3.fromHex"#f0fdf4",
Placeholder=Color3.fromHex"#4fbf7a",
Background=Color3.fromHex"#0a1b0f",
Button=Color3.fromHex"#16a34a",
Icon=Color3.fromHex"#4ade80",

ElementBackground=Color3.fromHex"#28342A",
ElementBackgroundTransparency=0,
},

Red={
Name="Red",

Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",

ElementBackground=Color3.fromHex"#322221",
ElementBackgroundTransparency=0,
},

Indigo={
Name="Indigo",

Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",

Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",

ElementBackground=Color3.fromHex"#282543",
ElementBackgroundTransparency=0,
},

Sky={
Name="Sky",

Accent=Color3.fromHex"#00d4ff",
Dialog=Color3.fromHex"#0a4d66",

Text=Color3.fromHex"#e6f7ff",
Placeholder=Color3.fromHex"#66b3cc",
Background=Color3.fromHex"#051a26",
Button=Color3.fromHex"#00a8cc",
Icon=Color3.fromHex"#2db8d9",

Toggle=Color3.fromHex"#00d9d9",
Slider=Color3.fromHex"#00d4ff",
Checkbox=Color3.fromHex"#00d4ff",

PanelBackground=Color3.fromHex"#0d3a47",
PanelBackgroundTransparency=0.8,

ElementBackground=Color3.fromHex"#172E3B",
ElementBackgroundTransparency=0,
},

Violet={
Name="Violet",

Accent=Color3.fromHex"#6d28d9",
Dialog=Color3.fromHex"#3c1361",

Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#8f7ee0",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#8b5cf6",

ElementBackground=Color3.fromHex"#342650",
ElementBackgroundTransparency=0,
},

Amber={
Name="Amber",

Accent=b:Gradient({
["0"]={Color=Color3.fromHex"#b45309",Transparency=0},
["100"]={Color=Color3.fromHex"#d97706",Transparency=0},
},{Rotation=45}),

Dialog=b:Gradient({
["0"]={Color=Color3.fromHex"#451a03",Transparency=0},
["100"]={Color=Color3.fromHex"#6b2e05",Transparency=0},
},{Rotation=90}),






Text=b:Gradient({
["0"]={Color=Color3.fromHex"#fffbeb",Transparency=0},
["100"]={Color=Color3.fromHex"#fff7ed",Transparency=0},
},{Rotation=45}),

Placeholder=b:Gradient({
["0"]={Color=Color3.fromHex"#d1a326",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

Background=b:Gradient({
["0"]={Color=Color3.fromHex"#1c1003",Transparency=0},
["100"]={Color=Color3.fromHex"#3f210d",Transparency=0},
},{Rotation=90}),

Button=b:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Icon=Color3.fromHex"#f59e0b",

Toggle=b:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Slider=Color3.fromHex"#d97706",

Checkbox=b:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

ElementBackground=Color3.fromHex"#3A2E22",
ElementBackgroundTransparency=0,
},

Emerald={
Name="Emerald",

Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",

Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",

ElementBackground=Color3.fromHex"#202E2A",
ElementBackgroundTransparency=0,
},

Midnight={
Name="Midnight",

Accent=Color3.fromHex"#1e3a8a",
Dialog=Color3.fromHex"#0c1e42",

Text=Color3.fromHex"#dbeafe",
Placeholder=Color3.fromHex"#2f74d1",
Background=Color3.fromHex"#0a0f1e",
Button=Color3.fromHex"#2563eb",
Primary=Color3.fromHex"#2563eb",
Icon=Color3.fromHex"#5591f4",

ElementBackground=Color3.fromHex"#242836",
ElementBackgroundTransparency=0,
},

Crimson={
Name="Crimson",

Accent=Color3.fromHex"#b91c1c",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#6f757b",
Background=Color3.fromHex"#0c0404",
Button=Color3.fromHex"#991b1b",
Icon=Color3.fromHex"#dc2626",

ElementBackground=Color3.fromHex"#251F1F",
ElementBackgroundTransparency=0,
},

MonokaiPro={
Name="Monokai Pro",

Accent=Color3.fromHex"#fc9867",
Dialog=Color3.fromHex"#1e1e1e",

Text=Color3.fromHex"#fcfcfa",
Placeholder=Color3.fromHex"#afafaf",
Background=Color3.fromHex"#191622",
Button=Color3.fromHex"#ab9df2",
Icon=Color3.fromHex"#a9dc76",

ElementBackground=Color3.fromHex"#323039",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=23,
},
},

CottonCandy={
Name="Cotton Candy",

Accent=Color3.fromHex"#ec4899",
Dialog=Color3.fromHex"#2d1b3d",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#8a5fd3",
Background=Color3.fromHex"#1a0b2e",
Button=Color3.fromHex"#d946ef",
Slider=Color3.fromHex"#d946ef",
Icon=Color3.fromHex"#06b6d4",

ElementBackground=Color3.fromHex"#312643",
ElementBackgroundTransparency=0,
},

Mellowsi={
Name="Mellowsi",

Accent=Color3.fromHex"#342A1E",
Dialog=Color3.fromHex"#291C13",

Text=Color3.fromHex"#F5EBDD",
Placeholder=Color3.fromHex"#9C8A73",
Background=Color3.fromHex"#1C1002",
Button=Color3.fromHex"#342A1E",
Icon=Color3.fromHex"#C9B79C",

Toggle=Color3.fromHex"#a9873f",
Slider=Color3.fromHex"#C9A24D",
Checkbox=Color3.fromHex"#C9A24D",

ElementBackground=Color3.fromHex"#33291E",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=52,
},
},

Rainbow={
Name="Rainbow",

Accent=b:Gradient({
["0"]={Color=Color3.fromHex"#00ff41",Transparency=0},
["33"]={Color=Color3.fromHex"#00ffff",Transparency=0},
["66"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["100"]={Color=Color3.fromHex"#8000ff",Transparency=0},
},{Rotation=45}),

Dialog=b:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#8000ff",Transparency=0},
["50"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["75"]={Color=Color3.fromHex"#00ff80",Transparency=0},
["100"]={Color=Color3.fromHex"#ff8000",Transparency=0},
},{Rotation=135}),


Text=Color3.fromHex"#ffffff",
Placeholder=Color3.fromHex"#00ff80",

Background=b:Gradient({
["0"]={Color=Color3.fromHex"#ff0040",Transparency=0},
["20"]={Color=Color3.fromHex"#ff4000",Transparency=0},
["40"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["60"]={Color=Color3.fromHex"#00ff40",Transparency=0},
["80"]={Color=Color3.fromHex"#0040ff",Transparency=0},
["100"]={Color=Color3.fromHex"#4000ff",Transparency=0},
},{Rotation=90}),

Button=b:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#ff8000",Transparency=0},
["50"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["75"]={Color=Color3.fromHex"#80ff00",Transparency=0},
["100"]={Color=Color3.fromHex"#00ffff",Transparency=0},
},{Rotation=60}),

Icon=Color3.fromHex"#ffffff",
},
}
end end function a.q()

return function()
local function theme(b,c)
return{Name=b,Accent=c,Dialog='#1B1E24',Background=c,Text='#E8EBEF',Icon='#B9C1CB',
Primary='#84FF4D',Secondary='#8B5CF6',Button='#84FF4D',WindowBackground=c,PanelBackground='#1B1E24',
PanelBackgroundTransparency=0.3,ElementBackground='#252830',ElementBackgroundTransparency=0.28,
ElementBackgroundHover='#2C3039',ElementDesc='#A4ACB8',TabBackgroundActive='#242D27',
TabBackgroundActiveTransparency=0,TabBorderTransparencyActive=1,TabTextTransparency=0.28,
TabIconTransparency=0.32,TabTextTransparencyActive=0,TabIconTransparencyActive=0,
ToggleOff='#3D424D',ToggleBar='#F2F4F7',Toggle='#84FF4D',Slider='#84FF4D',Notification='#1B1E24',
Tooltip='#23262E',DropdownBackground='#1B1E24',BannerBackground='#191C23',BannerMuted='#A6ADBB',
StatusBackground='#202B22',StatusText='#84FF4D',Divider='#383D48',Notification2Transparency=1,
NotificationContentTransparency=0.15,DropdownTabBackground='#29332B'}
end
return{HussGraphite=theme('HussGraphite','#131519'),HussMidnight=theme('HussMidnight','#10131A')}
end end function a.r()

local b={}

local c=a.load'e'
local d=c.New local e=
c.Tween

function b.New(f,g,h,j,k,l)
local m=k or 10
local n
local o=c.Icon(g)
if g and g~=""and o then
n=d("ImageLabel",{
Image=o[1],
ImageRectSize=o[2].ImageRectSize,
ImageRectOffset=o[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local p=d("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(c.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,n and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=j and"Placeholder"or"Text",
},
Text=f,
})

local q=d("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=h,
BackgroundTransparency=1,
Text="",
},{
d("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
c.NewRoundFrame(m,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not l and c.NewRoundFrame(m,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})or nil,
c.NewRoundFrame(m,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
d("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
d("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
n,
p,
}),
}),
})

return q
end

return b end function a.s()

local b={}

local c=cloneref or clonereference or function(c)
return c
end
local d=c(game:GetService"UserInputService")

local e=a.load'e'
local f=e.New

function b.New(g,h,j,k,l)
local m=f("Frame",{
Size=UDim2.new(0,k,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=h,
ZIndex=999,
Active=true,
})

local n=e.NewRoundFrame(k/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=m,
})

local o=f("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=n,
})

local p=e:GenerateUniqueID()
local q=false
local r,s

local function UpdateVisuals()
local t=g.AbsoluteCanvasSize.Y
local u=g.AbsoluteWindowSize.Y

if t<=u then
n.Visible=false
return
end

n.Visible=true

local v=math.clamp(u/t,0.05,1)
n.Size=UDim2.new(1,0,v,0)

local w=t-u
local x=1-v

if w>0 then
local y=g.CanvasPosition.Y/w
n.Position=UDim2.new(0,0,math.clamp(y*x,0,x),0)
else
n.Position=UDim2.new(0,0,0,0)
end
end

local function StopDrag()
if l.CurrentInput==p then
l.CurrentInput=nil
end
q=false
g.ScrollingEnabled=true
if r then
r:Disconnect()
end
if s then
s:Disconnect()
end
end

e.AddSignal(o.InputBegan,function(t)
if
t.UserInputType~=Enum.UserInputType.MouseButton1
and t.UserInputType~=Enum.UserInputType.Touch
then
return
end
if q then
return
end
if l.CurrentInput and l.CurrentInput~=p then
return
end

l.CurrentInput=p

q=true
g.ScrollingEnabled=false

local u=t.Position.Y
local v=g.CanvasPosition.Y

r=e.AddSignal(d.InputChanged,function(w)
if
w.UserInputType==Enum.UserInputType.MouseMovement
or w.UserInputType==Enum.UserInputType.Touch
then
local x=w.Position.Y-u

local y=g.AbsoluteCanvasSize.Y
local z=g.AbsoluteWindowSize.Y
local A=math.max(y-z,0)

local B=m.AbsoluteSize.Y
local C=n.AbsoluteSize.Y
local D=math.max(B-C,1)

local E=x*(A/D)

g.CanvasPosition=
Vector2.new(g.CanvasPosition.X,math.clamp(v+E,0,A))
end
end)

s=e.AddSignal(d.InputEnded,function(w)
if w.UserInputType==t.UserInputType then
if l.CurrentInput and l.CurrentInput~=p then
return
end

l.CurrentInput=nil

StopDrag()
end
end)
end)

e.AddSignal(g:GetPropertyChangedSignal"AbsoluteWindowSize",UpdateVisuals)
e.AddSignal(g:GetPropertyChangedSignal"AbsoluteCanvasSize",UpdateVisuals)
e.AddSignal(g:GetPropertyChangedSignal"CanvasPosition",UpdateVisuals)

UpdateVisuals()

return m
end

return b end function a.t()

local b={}

local c=a.load'e'
local d=c.New
local e=c.Tween

function b.New(f,g,h)
local j={
Title=g.Title or"Tag",
Icon=g.Icon,
Color=g.Color or Color3.fromHex"#315dff",
Radius=g.Radius or 999,
Border=g.Border or false,

TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
IconSize=16,
}

local k
if j.Icon then
k=c.Image(j.Icon,j.Icon,0,g.Window,"Tag",false)

k.Size=UDim2.new(0,j.IconSize,0,j.IconSize)
k.ImageLabel.ImageColor3=typeof(j.Color)=="Color3"
and c.GetTextColorForHSB(j.Color)
or typeof(j.Color)=="string"
and(c.GetTextColorForHSB(c.GetThemeProperty(j.Color,c.Theme)))
end

local l=d("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=j.TextSize,
FontFace=Font.new(c.Font,Enum.FontWeight.SemiBold),
Text=j.Title,
TextColor3=typeof(j.Color)=="Color3"and c.GetTextColorForHSB(j.Color)or typeof(
j.Color
)=="string"and(c.GetTextColorForHSB(c.GetThemeProperty(j.Color,c.Theme))),
LayoutOrder=9999,
})

local m

if typeof(j.Color)=="table"then
m=d"UIGradient"
for n,o in next,j.Color do
m[n]=o
end

l.TextColor3=c.GetTextColorForHSB(c.GetAverageColor(m))
if k then
k.ImageLabel.ImageColor3=c.GetTextColorForHSB(c.GetAverageColor(m))
end
end

local n=c.NewRoundFrame(j.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,j.Height),
Parent=h,
ImageColor3=typeof(j.Color)=="Color3"and j.Color
or typeof(j.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(j.Color)=="string"and{
ImageColor3=j.Color,
},
},{
m,
c.NewRoundFrame(j.Radius+1,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.75,
}),
d("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
k,
l,
d("UIPadding",{
PaddingLeft=UDim.new(0,j.Padding),
PaddingRight=UDim.new(0,j.Padding),
}),
d("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,j.Padding/1.5),
}),
}),
})

function j.SetTitle(o,p)
j.Title=p
l.Text=p

return j
end

function j.SetColor(o,p)
j.Color=p
if typeof(p)=="table"then
local q=c.GetAverageColor(p)
e(l,0.06,{TextColor3=c.GetTextColorForHSB(q)}):Play()
local r=n:FindFirstChildOfClass"UIGradient"or d("UIGradient",{Parent=n})
for s,t in next,p do
r[s]=t
end
e(n,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if m then
m:Destroy()
end
e(l,0.06,{TextColor3=c.GetTextColorForHSB(p)}):Play()
if k then
e(k.ImageLabel,0.06,{ImageColor3=c.GetTextColorForHSB(p)}):Play()
end
e(n,0.06,{ImageColor3=p}):Play()
end

return j
end

function j.SetIcon(o,p)
j.Icon=p

if k then
k:Destroy()
k=nil
end

if p then
k=c.Image(p,p,0,g.Window,"Tag",false)

k.Size=UDim2.new(0,j.IconSize,0,j.IconSize)
k.Parent=n:FindFirstChild"Content"

if typeof(j.Color)=="Color3"then
k.ImageLabel.ImageColor3=c.GetTextColorForHSB(j.Color)
elseif typeof(j.Color)=="table"then
k.ImageLabel.ImageColor3=c.GetTextColorForHSB(c.GetAverageColor(m))
end
end
return j
end

function j.Destroy(o)
n:Destroy()
return j
end

c:OnThemeChange(function(o,p)
l.TextColor3=c.GetTextColorForHSB(c.GetThemeProperty(j.Color,c.Theme))
k.ImageLabel.ImageColor3=
c.GetTextColorForHSB(c.GetThemeProperty(j.Color,c.Theme))
end)

return j
end

return b end function a.u()

return{Init=function()return false end,Parser={}}end function a.v()

local b={}

local c=a.load'e'
local d=c.New
local e=c.Tween


local f=(cloneref or clonereference or function(f)return f end)


f(game:GetService"UserInputService")


function b.New(g)
local h={
Button=nil
}

local j













local k=d("TextLabel",{
Text=g.Title,
TextSize=17,
FontFace=Font.new(c.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})

local l=c.Icon"move"
local m=d("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
d("ImageLabel",{
Image=l and l[1],
ImageRectOffset=l and l[2]and l[2].ImageRectPosition,
ImageRectSize=l and l[2]and l[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.3,
})
})
local n=d("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=.9,
})

local o=d("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=g.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})


local p=d("UIScale",{
Scale=1,
})

local q=d("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=o,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
p,
d("UICorner",{
CornerRadius=UDim.new(1,0)
}),
d("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
d("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff")
})
}),
m,
n,

d("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

d("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
d("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
j,
d("UIListLayout",{
Padding=UDim.new(0,g.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
k,
d("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
d("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})

h.Button=q



function h.SetIcon(r,s)
if j then
j:Destroy()
end
if s then
j=c.Image(
s,
g.Title,
0,
g.Folder,
"OpenButton",
true,
g.IconThemed
)
j.Size=UDim2.new(0,22,0,22)
j.LayoutOrder=-1
j.Parent=h.Button.TextButton
end
end

if g.Icon then
h:SetIcon(g.Icon)
end



c.AddSignal(q:GetPropertyChangedSignal"AbsoluteSize",function()
o.Size=UDim2.new(
0,q.AbsoluteSize.X,
0,q.AbsoluteSize.Y
)
end)

c.AddSignal(q.TextButton.MouseEnter,function()
e(q.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
c.AddSignal(q.TextButton.MouseLeave,function()
e(q.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local r=c.Drag(o)


function h.Visible(s,t)
o.Visible=t
end

function h.SetScale(s,t)
p.Scale=t
end

function h.Edit(s,t)
local u={
Title=t.Title,
Icon=t.Icon,
Enabled=t.Enabled,
Position=t.Position,
OnlyIcon=t.OnlyIcon or false,
Draggable=t.Draggable or nil,
OnlyMobile=t.OnlyMobile,
CornerRadius=t.CornerRadius or UDim.new(1,0),
StrokeThickness=t.StrokeThickness or 2,
Scale=t.Scale or 1,
Color=t.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}



if u.Enabled==false then
g.IsOpenButtonEnabled=false
end

if u.OnlyMobile~=false then
u.OnlyMobile=true
else
g.IsPC=false
end


if u.Draggable==false and m and n then
m.Visible=u.Draggable
n.Visible=u.Draggable

if r then
r:Set(u.Draggable)
end
end

if u.Position and o then
o.Position=u.Position
end

if u.OnlyIcon==true and k then
k.Visible=false
q.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
q.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
elseif u.OnlyIcon==false then
k.Visible=true
q.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
q.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if k then
if u.Title then
k.Text=u.Title
c:ChangeTranslationKey(k,u.Title)
elseif u.Title==nil then

end
end

if u.Icon then
h:SetIcon(u.Icon)
end

q.UIStroke.UIGradient.Color=u.Color
if Glow then
Glow.UIGradient.Color=u.Color
end

q.UICorner.CornerRadius=u.CornerRadius
q.TextButton.UICorner.CornerRadius=UDim.new(u.CornerRadius.Scale,u.CornerRadius.Offset-4)
q.UIStroke.Thickness=u.StrokeThickness

h:SetScale(u.Scale)
end

return h
end



return b end function a.w()
local b={}

local c=a.load'e'
local d=c.New
local e=c.Tween


function b.New(f,g,h,j,k,l)
local m={
Container=nil,
TooltipSize=16,

TooltipArrowSizeX=k=="Small"and 16 or 24,
TooltipArrowSizeY=k=="Small"and 6 or 9,

PaddingX=k=="Small"and 12 or 14,
PaddingY=k=="Small"and 7 or 9,

Radius=8,

TitleFrame=nil,
}

j=j or""
l=l~=false

local n=d("TextLabel",{
AutomaticSize="XY",
TextWrapped=l,
BackgroundTransparency=1,
FontFace=Font.new(c.Font,Enum.FontWeight.Medium),
Text=f,
TextSize=k=="Small"and 12 or 13,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..j.."Text",
}
})

m.TitleFrame=n

local o=d("UIScale",{
Scale=.97
})

local p=d("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=g,

Visible=false
},{
d("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
d("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=h,
Name="Arrow",
},{
d("ImageLabel",{
Size=UDim2.new(0,m.TooltipArrowSizeX,0,m.TooltipArrowSizeY),
BackgroundTransparency=1,

Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..j,
},
},{










}),
}),
c.NewRoundFrame(m.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..j,
},
ImageTransparency=1,
Name="Background",
},{



d("Frame",{



AutomaticSize="XY",
BackgroundTransparency=1,
},{
d("UICorner",{
CornerRadius=UDim.new(0,16),
}),
d("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),

n,
d("UIPadding",{
PaddingTop=UDim.new(0,m.PaddingY),
PaddingLeft=UDim.new(0,m.PaddingX),
PaddingRight=UDim.new(0,m.PaddingX),
PaddingBottom=UDim.new(0,m.PaddingY),
}),
})
}),
o,
d("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
m.Container=p

function m.Open(q)
p.Visible=true


e(p.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(p.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(n,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(o,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function m.Close(q,r)

e(p.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(p.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(n,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
e(o,.35,{Scale=.97},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()

r=r~=false
if r then
task.wait(.35)

p.Visible=false
p:Destroy()
end
end

return m
end



return b end function a.x()
game:GetService"ReplicatedStorage"
local b=a.load'e'
local c=b.New
local d=b.NewRoundFrame
local e=b.Tween

local f=(cloneref or clonereference or function(f)
return f
end)

f(game:GetService"UserInputService")

local g=a.load't'

local function Color3ToHSB(h)
local j,k,l=h.R,h.G,h.B
local m=math.max(j,k,l)
local n=math.min(j,k,l)
local o=m-n

local p=0
if o~=0 then
if m==j then
p=(k-l)/o%6
elseif m==k then
p=(l-j)/o+2
else
p=(j-k)/o+4
end
p=p*60
else
p=0
end

local q=(m==0)and 0 or(o/m)
local r=m

return{
h=math.floor(p+0.5),
s=q,
b=r,
}
end

local function GetPerceivedBrightness(h)
local j=h.R
local k=h.G
local l=h.B
return 0.299*j+0.587*k+0.114*l
end

local function GetTextColorForHSB(h)
local j=Color3ToHSB(h)local
k, l, m=j.h, j.s, j.b
if GetPerceivedBrightness(h)>0.5 then
return Color3.fromHSV(k/360,0,0.05)
else
return Color3.fromHSV(k/360,0,0.98)
end
end

return function(h)
local j={
Title=h.Title,
Desc=h.Desc or nil,
Hover=h.Hover,
Thumbnail=h.Thumbnail,
ThumbnailSize=h.ThumbnailSize or 80,
Image=h.Image,
IconThemed=h.IconThemed or false,
ImageSize=h.ImageSize or 30,
Color=h.Color,
Scalable=h.Scalable,
Parent=h.Parent,
Justify=h.Justify or"Between",
UIPadding=h.Window.ElementConfig.UIPadding,
UICorner=h.Window.ElementConfig.UICorner,
Size=h.Size or"Default",
Tags=h.Tags or{},
UIElements={},

Index=h.Index,
}

local k=j.Size=="Small"and-4 or j.Size=="Large"and 4 or 0
local l=j.Size=="Small"and-4 or j.Size=="Large"and 4 or 0

local m=j.ImageSize
local n=j.ThumbnailSize
local o=true


local p=0

local q
local r
if j.Thumbnail then
q=b.Image(
j.Thumbnail,
j.Title,
h.Window.NewElements and j.UICorner-11 or(j.UICorner-4),
h.Window.Folder,
"Thumbnail",
false,
j.IconThemed
)
q.Size=UDim2.new(1,0,0,n)
end
if j.Image then
r=b.Image(
j.Image,
j.Title,
h.Window.NewElements and j.UICorner-11 or(j.UICorner-4),
h.Window.Folder,
"Image",
j.IconThemed,
not j.Color and true or false,
"ElementIcon"
)

if typeof(j.Color)=="string"and not string.find(j.Image,"rbxthumb")then
r.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(b.Colors[j.Color]))
elseif typeof(j.Color)=="Color3"and not string.find(j.Image,"rbxthumb")then
r.ImageLabel.ImageColor3=GetTextColorForHSB(j.Color)
end

r.Size=UDim2.new(0,m,0,m)

p=m
end

local function CreateText(s,t)
local u=typeof(j.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(b.Colors[j.Color]))
or typeof(j.Color)=="Color3"and GetTextColorForHSB(j.Color)

return c("TextLabel",{
BackgroundTransparency=1,
Text=s or"",
TextSize=t=="Desc"and 13 or 14,
TextXAlignment="Left",
ThemeTag={
TextColor3=not j.Color and("Element"..t)or nil,
},
TextColor3=j.Color and u or nil,
TextTransparency=t=="Desc"and 0.12 or 0,
TextWrapped=true,
Size=UDim2.new(j.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=j.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(b.Font,t=="Desc"and Enum.FontWeight.Regular or Enum.FontWeight.Medium),
})
end

local s=CreateText(j.Title,"Title")
local t=CreateText(j.Desc,"Desc")
if not j.Title or j.Title==""then
t.Visible=false
end
if not j.Desc or j.Desc==""then
t.Visible=false
end

j.UIElements.Title=s
j.UIElements.Desc=t

j.UIElements.Container=c("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
c("UIListLayout",{
Padding=UDim.new(0,j.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=j.Justify=="Between"and"Left"or"Center",
}),
q,
c("Frame",{
Size=UDim2.new(
j.Justify=="Between"and 1 or 0,
j.Justify=="Between"and-h.TextOffset or 0,
0,
0
),
AutomaticSize=j.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
c("UIListLayout",{
Padding=UDim.new(0,j.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=h.Window.NewElements and(j.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=j.Justify~="Between"and j.Justify or"Center",
}),
r,
c("Frame",{
BackgroundTransparency=1,
AutomaticSize=j.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
j.Justify=="Between"and 1 or 0,
j.Justify=="Between"and(r and-p-j.UIPadding or-p)
or 0,
1,
0
),
Name="TitleFrame",
},{
c("UIPadding",{
PaddingTop=UDim.new(0,(h.Window.NewElements and j.UIPadding/2 or 0)+l),
PaddingLeft=UDim.new(0,(h.Window.NewElements and j.UIPadding/2 or 0)+k),
PaddingRight=UDim.new(
0,
(h.Window.NewElements and j.UIPadding/2 or 0)+k
),
PaddingBottom=UDim.new(
0,
(h.Window.NewElements and j.UIPadding/2 or 0)+l
),
}),
c("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
c("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=-99,
BackgroundTransparency=1,
ScrollingDirection="X",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
Visible=false,
},{
c("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,h.Window.UIPadding/2),
}),
}),
c("Frame",{
Name="Space",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Visible=false,
}),
s,
t,
}),
}),
})

for u,v in next,h.Tags or{}do
if not j.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
j.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible=true
j.UIElements.Container.TitleFrame.TitleFrame.Space.Visible=true
end
g:New(v,j.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end

b.AddSignal(
j.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal
"AbsoluteContentSize"
,
function()
j.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size=UDim2.new(
1,
0,
0,
j.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
/h.ParentConfig.UIScale
)
end
)





local u=b.Image("lock","lock",0,h.Window.Folder,"Lock",false)
u.Size=UDim2.new(0,20,0,20)
u.ImageLabel.ImageColor3=Color3.new(1,1,1)
u.ImageLabel.ImageTransparency=0.4

local v=c("TextLabel",{
Text="Locked",
TextSize=18,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})

local w=c("Frame",{
Size=UDim2.new(1,j.UIPadding*2,1,j.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local x,y=d(j.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=w,
},{
c("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
u,
v,
},nil,true)local

z=d(j.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=w,
},{
c("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local A,B=d(j.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=w,
},{
c("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)local

C=d(j.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Visible=false,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=w,
},{
c("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
c("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
},nil,true)

local D,E=d(j.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=w,
},{
c("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
c("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local F,G=d(j.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=j.Color and 0.05 or(not h.Window.NewElements and 0.93 or nil),



Parent=h.Parent,
ThemeTag={
ImageColor3=not j.Color and(h.Window.NewElements and"ElementBackground"or"Text")or nil,
ImageTransparency=not j.Color
and(h.Window.NewElements and"ElementBackgroundTransparency"or nil)
or nil,
},
ImageColor3=j.Color and(typeof(j.Color)=="string"and Color3.fromHex(
b.Colors[j.Color]
)or typeof(j.Color)=="Color3"and j.Color)or nil,
},{
j.UIElements.Container,
w,
c("UIPadding",{
PaddingTop=UDim.new(0,j.UIPadding),
PaddingLeft=UDim.new(0,j.UIPadding),
PaddingRight=UDim.new(0,j.UIPadding),
PaddingBottom=UDim.new(0,j.UIPadding),
}),
},true,true)

j.UIElements.Main=F
j.UIElements.Locked=x

if j.Hover then
b.AddSignal(F.MouseEnter,function()
if o then

e(D,0.12,{ImageTransparency=0.9}):Play()
e(C,0.12,{ImageTransparency=0.8}):Play()
b.AddSignal(F.MouseMoved,function(H,I)
D.HoverGradient.Offset=
Vector2.new(((H-F.AbsolutePosition.X)/F.AbsoluteSize.X)-0.5,0)
C.HoverGradient.Offset=
Vector2.new(((H-F.AbsolutePosition.X)/F.AbsoluteSize.X)-0.5,0)
end)
end
end)
b.AddSignal(F.InputEnded,function()
if o then

e(D,0.12,{ImageTransparency=1}):Play()
e(C,0.12,{ImageTransparency=1}):Play()
end
end)
end

function j.SetTitle(H,I)
j.Title=I
s.Text=I
end

function j.SetDesc(H,I)
j.Desc=I
t.Text=I or""
if not I then
t.Visible=false
elseif not t.Visible then
t.Visible=true
end
end

function j.Colorize(H,I,J)
if j.Color then
I[J]=typeof(j.Color)=="string"
and GetTextColorForHSB(Color3.fromHex(b.Colors[j.Color]))
or typeof(j.Color)=="Color3"and GetTextColorForHSB(j.Color)
or nil
end
end

if h.ElementTable then
b.AddSignal(s:GetPropertyChangedSignal"Text",function()
if j.Title~=s.Text then
j:SetTitle(s.Text)
h.ElementTable.Title=s.Text
end
end)
b.AddSignal(t:GetPropertyChangedSignal"Text",function()
if j.Desc~=t.Text then
j:SetDesc(t.Text)
h.ElementTable.Desc=t.Text
end
end)
end





function j.SetThumbnail(H,I,J)
j.Thumbnail=I
if J then
j.ThumbnailSize=J
n=J
end

if q then
if I then
q:Destroy()
q=b.Image(
I,
j.Title,
j.UICorner-3,
h.Window.Folder,
"Thumbnail",
false,
j.IconThemed
)
if q then
q.Size=UDim2.new(1,0,0,n)
q.Parent=j.UIElements.Container
local K=j.UIElements.Container:FindFirstChild"UIListLayout"
if K then
q.LayoutOrder=-1
end
end
else
q.Visible=false
end
else
if I then
q=b.Image(
I,
j.Title,
j.UICorner-3,
h.Window.Folder,
"Thumbnail",
false,
j.IconThemed
)
if q then
q.Size=UDim2.new(1,0,0,n)
q.Parent=j.UIElements.Container
local K=j.UIElements.Container:FindFirstChild"UIListLayout"
if K then
q.LayoutOrder=-1
end
end
end
end
end

function j.SetImage(H,I,J)
j.Image=I
if J then
j.ImageSize=J
m=J
end

if I then
local K=r and r.Parent or j.UIElements.Container.TitleFrame
if r then
r:Destroy()
end

r=b.Image(
I,
I,
j.UICorner-3,
h.Window.Folder,
"Image",
not j.Color and true or false
)
if r then
if typeof(j.Color)=="string"and not string.find(j.Image,"rbxthumb")then
r.ImageLabel.ImageColor3=
GetTextColorForHSB(Color3.fromHex(b.Colors[j.Color]))
elseif typeof(j.Color)=="Color3"and not string.find(j.Image,"rbxthumb")then
r.ImageLabel.ImageColor3=GetTextColorForHSB(j.Color)
end

r.Visible=true
r.Parent=K
r.LayoutOrder=-99

r.Size=UDim2.new(0,m,0,m)
p=j.ImageSize+j.UIPadding
end
else
if r then
r.Visible=true
end
p=0
end

j.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-p,1,0)
end

function j.Destroy(H)
F:Destroy()
end

function j.Lock(H,I)
o=false
x.Active=true
x.Visible=true
v.Text=I or"Locked"
end

function j.Unlock(H)
o=true
x.Active=false
x.Visible=false
end

function j.Highlight(H)
local I=c("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=z,
})

local J=c("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=A,
})

z.ImageTransparency=0.65
A.ImageTransparency=0.88

e(I,0.75,{
Offset=Vector2.new(1,0),
}):Play()

e(J,0.75,{
Offset=Vector2.new(1,0),
}):Play()

b.Spawn(function()
task.wait(0.75)
z.ImageTransparency=1
A.ImageTransparency=1
I:Destroy()
J:Destroy()
end)
end

function j.UpdateShape(H)
if h.Window.NewElements then
local I=b:GetElementPosition(
H.Elements,
j.Index,
h.ParentConfig.ParentTable.__type=="HStack"or h.ParentConfig.ParentTable.__type=="Group"
)

if I and F then
G:SetType(I)
y:SetType(I)
B:SetType(I)

E:SetType(I)

end
end
end





return j
end end function a.y()

local b=a.load'e'
local c=b.New

local d={}

local e=a.load'n'.New

function d.New(f,g)
g.Hover=false
g.TextOffset=0
g.ParentConfig=g
g.IsButtons=g.Buttons and#g.Buttons>0 and true or false

local h={
__type="Paragraph",
Title=g.Title or"Paragraph",
Desc=g.Desc or nil,

Locked=g.Locked or false,
}
local j=a.load'x'(g)

h.ParagraphFrame=j
if g.Buttons and#g.Buttons>0 then
local k=c("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=j.UIElements.Container,
},{
c("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})

for l,m in next,g.Buttons do
local n=e(
m.Title,
m.Icon,
m.Callback,
m.Variant or"White",
k,
nil,
nil,
g.Window.NewElements and 999 or 10
)
n.Size=UDim2.new(1,0,0,38)

end
end

return h.__type,h
end

return d end function a.z()

local b=a.load'e'local c=
b.New

local d={}

function d.New(e,f)
local g={
__type="Button",
Title=f.Title or"Button",
Desc=f.Desc or nil,
Icon=f.Icon or"mouse-pointer-click",
IconThemed=f.IconThemed or false,
IconColor=f.IconColor or nil,
Color=f.Color,
Justify=f.Justify or"Between",
IconAlign=f.IconAlign or"Right",
Locked=f.Locked or false,
LockedTitle=f.LockedTitle,
Callback=f.Callback or function()end,
UIElements={},
}

local h=true

g.ButtonFrame=a.load'x'{
Title=g.Title,
Desc=g.Desc,
Parent=f.Parent,




Window=f.Window,
Color=g.Color,
Justify=g.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=f.Tab,
Index=f.Index,
ElementTable=g,
ParentConfig=f,
Size=f.Size,
Tags=f.Tags,
}














g.UIElements.ButtonIcon=b.Image(
g.Icon,
g.Icon,
0,
f.Window.Folder,
"Button",
not(g.Color or g.IconColor)and true or nil,
g.IconThemed
)

if g.IconColor then
g.UIElements.ButtonIcon.ImageLabel.ImageColor3=g.IconColor
end

g.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
g.UIElements.ButtonIcon.Parent=g.Justify=="Between"and g.ButtonFrame.UIElements.Main
or g.ButtonFrame.UIElements.Container.TitleFrame
g.UIElements.ButtonIcon.LayoutOrder=g.IconAlign=="Left"and-99999 or 99999
g.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
g.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

g.ButtonFrame:Colorize(g.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function g.Lock(j)
g.Locked=true
h=false
return g.ButtonFrame:Lock(g.LockedTitle)
end
function g.Unlock(j)
g.Locked=false
h=true
return g.ButtonFrame:Unlock()
end

if g.Locked then
g:Lock()
end

b.AddSignal(g.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if h then
b.Spawn(function()
b.SafeCallback(g.Callback)
end)
end
end)
return g.__type,g
end

return d end function a.A()



local b=a.load'e'
local c={}
function c.New(d,e,f,g,h,j,k)
local l={Value=d==true}
local m=b.New('Frame',{Size=UDim2.fromOffset(42,24),BackgroundTransparency=1,Parent=g})
local n=b.New('Frame',{Name='ToggleFrame',Parent=m,Size=UDim2.fromScale(1,1),
ThemeTag={BackgroundColor3=l.Value and'Toggle'or'ToggleOff'}},
{b.New('UICorner',{CornerRadius=UDim.new(1,0)})})
local o=b.New('Frame',{Name='Thumb',Parent=n,Size=UDim2.fromOffset(18,18),
Position=UDim2.fromOffset(l.Value and 21 or 3,3),BackgroundColor3=Color3.fromRGB(245,247,250)},
{b.New('UICorner',{CornerRadius=UDim.new(1,0)})})
function l.Set(p,q,r,s)
p.Value=q==true
b.Tween(o,0.14,{BackgroundColor3=p.Value and Color3.fromRGB(20,29,18)or Color3.fromRGB(225,230,238)}):Play()
b.SetThemeTag(n,{BackgroundColor3=p.Value and'Toggle'or'ToggleOff'},0.14)
if s then o.Position=UDim2.fromOffset(p.Value and 21 or 3,3)
else b.Tween(o,0.18,{Position=UDim2.fromOffset(p.Value and 21 or 3,3)}):Play()end
if r then b.SafeCallback(h,p.Value)end
end
b.New('TextButton',{Name='Hitbox',Parent=n,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=''})
return m,l
end
return c end function a.B()

local b={}

local c=a.load'e'local d=
c.New
local e=c.Tween


function b.New(f,g,h,j,k,l)
local m={}

g=g or"sfsymbols:checkmark"

local n=9

local o=c.Image(
g,
g,
0,
(l and l.Window.Folder or"Temp"),
"Checkbox",
true,
false,
"CheckboxIcon"
)
o.Size=UDim2.new(1,-26+h,1,-26+h)
o.AnchorPoint=Vector2.new(0.5,0.5)
o.Position=UDim2.new(0.5,0,0.5,0)


local p=c.NewRoundFrame(n,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=j,
Size=UDim2.new(0,26,0,26),
},{
c.NewRoundFrame(n,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Checkbox",
},
ImageTransparency=1,
}),
c.NewRoundFrame(n,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ThemeTag={
ImageColor3="CheckboxBorder",
ImageTransparency="CheckboxBorderTransparency",
},
},{







}),

o,
},true)

function m.Set(q,r)
if r then
e(p.Layer,0.06,{
ImageTransparency=0,
}):Play()



e(o.ImageLabel,0.06,{
ImageTransparency=0,
}):Play()
else
e(p.Layer,0.05,{
ImageTransparency=1,
}):Play()



e(o.ImageLabel,0.06,{
ImageTransparency=1,
}):Play()
end

c.Spawn(function()
if k then
c.SafeCallback(k,r)
end
end)
end

return p,m
end


return b end function a.C()
local b=a.load'e'local c=
b.New local d=
b.Tween

local e=a.load'A'.New
local f=a.load'B'.New

local g={}

function g.New(h,j)
local k={
__type="Toggle",
Title=j.Title or"Toggle",
Desc=j.Desc or nil,
Locked=j.Locked or false,
LockedTitle=j.LockedTitle,
Value=j.Value,
Icon=j.Icon or nil,
IconSize=j.IconSize or 23,
Type=j.Type or"Toggle",
Callback=j.Callback or function()end,
UIElements={},
}
k.ToggleFrame=a.load'x'{
Title=k.Title,
Desc=k.Desc,




Window=j.Window,
Parent=j.Parent,
TextOffset=(52),
Hover=false,
Tab=j.Tab,
Index=j.Index,
ElementTable=k,
ParentConfig=j,
Tags=j.Tags,
}

local l=true

if k.Value==nil then
k.Value=false
end

function k.Lock(m)
k.Locked=true
l=false
return k.ToggleFrame:Lock(k.LockedTitle)
end
function k.Unlock(m)
k.Locked=false
l=true
return k.ToggleFrame:Unlock()
end

if k.Locked then
k:Lock()
end

local m=k.Value

local n,o
if k.Type=="Toggle"then
n,o=e(
m,
k.Icon,
k.IconSize,
k.ToggleFrame.UIElements.Main,
k.Callback,
j.Window.NewElements,
j
)
elseif k.Type=="Checkbox"then
n,o=f(
m,
k.Icon,
k.IconSize,
k.ToggleFrame.UIElements.Main,
k.Callback,
j
)
else
error("Unknown Toggle Type: "..tostring(k.Type))
end

n.AnchorPoint=Vector2.new(1,j.Window.NewElements and 0 or 0.5)
n.Position=UDim2.new(1,0,j.Window.NewElements and 0 or 0.5,0)

function k.Set(p,q,r,s)
if l then
o:Set(q,r~=false,s or false)
m=q
k.Value=q
end
end

k:Set(m,false,j.Window.NewElements)

local p=j.WindUI.GenerateGUID()

if j.Window.NewElements and o.Animate then
if k.Type=="Toggle"then
b.AddSignal(n.ToggleFrame.Hitbox.InputBegan,function(q)
if
not j.Window.IsToggleDragging
and(
q.UserInputType==Enum.UserInputType.MouseButton1
or q.UserInputType==Enum.UserInputType.Touch
)
then
if j.WindUI.CurrentInput and j.WindUI.CurrentInput~=p then
return
end

j.WindUI.CurrentInput=p
o:Animate(q,k)
end
end)
end





else
if k.Type=="Toggle"then
b.AddSignal(n.ToggleFrame.Hitbox.MouseButton1Click,function()
k:Set(not k.Value,nil,j.Window.NewElements)
end)
elseif k.Type=="Checkbox"then
b.AddSignal(n.MouseButton1Click,function()
k:Set(not k.Value,nil,j.Window.NewElements)
end)
end
end

return k.__type,k
end

return g end function a.D()

local b=(cloneref or clonereference or function(b)
return b
end)

local d=b(game:GetService"UserInputService")

local e=a.load'e'
local f=e.New
local g=e.Tween

local h={}

local j=false

function h.New(k,l)
local m={
__type="Slider",
Title=l.Title or nil,
Desc=l.Desc or nil,
Locked=l.Locked or nil,
LockedTitle=l.LockedTitle,
Value=l.Value or{},
Icons=l.Icons or nil,
IsTooltip=l.IsTooltip or false,
IsTextbox=l.IsTextbox,
Step=l.Step or 1,
Callback=l.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=l.Width or 170,
TextBoxWidth=l.Window.NewElements and 40 or 30,
ThumbSize=11,
IconSize=26,
}
m.Value.Min=m.Value.Min or 0
m.Value.Max=m.Value.Max or 100
assert(m.Value.Max>m.Value.Min and m.Step>0,'Slider requires Max > Min and Step > 0')
if m.Icons=={}then
m.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if m.IsTextbox==nil and m.Title==nil then
m.IsTextbox=false
else
m.IsTextbox=m.IsTextbox~=false
end

local n
local o
local p
local q=m.Value.Default or m.Value.Min or 0

local r=q local s=
(q-(m.Value.Min or 0))/((m.Value.Max or 100)-(m.Value.Min or 0))

local t=true
local u=m.Step%1~=0

local function FormatValue(v)
if u then
return tonumber(string.format("%.2f",v))
end
return math.floor(v+0.5)
end

local function CalculateValue(v)
if u then
return math.clamp(m.Value.Min+math.floor((v-m.Value.Min)/m.Step+0.5)*m.Step,m.Value.Min,m.Value.Max)
else
return math.clamp(m.Value.Min+math.floor((v-m.Value.Min)/m.Step+0.5)*m.Step,m.Value.Min,m.Value.Max)
end
end

local v,w
local x=32
if m.Icons then
if m.Icons.From then
v=e.Image(
m.Icons.From,
m.Icons.From,
0,
l.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
v.Size=UDim2.new(0,m.IconSize,0,m.IconSize)
x=x+m.IconSize-2
end
if m.Icons.To then
w=e.Image(
m.Icons.To,
m.Icons.To,
0,
l.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
w.Size=UDim2.new(0,m.IconSize,0,m.IconSize)
x=x+m.IconSize-2
end
end
m.SliderFrame=a.load'x'{
Title=m.Title,
Desc=m.Desc,
Parent=l.Parent,
TextOffset=m.Width,
Hover=false,
Tab=l.Tab,
Index=l.Index,
Window=l.Window,
ElementTable=m,
ParentConfig=l,
Tags=l.Tags,
}

m.UIElements.SliderIcon=e.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.82,
Size=UDim2.new(1,not m.IsTextbox and-x or(-m.TextBoxWidth-8),0,5),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
e.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new((q-m.Value.Min)/(m.Value.Max-m.Value.Min),0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Slider",
},
},{
e.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(
0,
l.Window.NewElements and(m.ThumbSize*2)or(m.ThumbSize+2),
0,
l.Window.NewElements and(m.ThumbSize+4)or(m.ThumbSize+2)
),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderThumb",
},
Name="Thumb",
},{
e.NewRoundFrame(999,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.5,
}),
}),
}),
})

m.UIElements.SliderContainer=f("Frame",{
Size=UDim2.new(m.Title==nil and 1 or 0,m.Title==nil and 0 or m.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,m.IsTextbox and(l.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=m.SliderFrame.UIElements.Main,
},{
f("UIListLayout",{
Padding=UDim.new(0,m.Title~=nil and 8 or 12),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=m.Icons
and(m.Icons.From and(m.Icons.To and"Center"or"Left")or m.Icons.To and"Right")
or"Center",
}),
v,
m.UIElements.SliderIcon,
w,
f("TextBox",{
Size=UDim2.new(0,m.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=FormatValue(q),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(e.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
Visible=m.IsTextbox,
}),
})

local y
if m.IsTooltip then
y=a.load'w'.New(
q,
m.UIElements.SliderIcon.Frame.Thumb,
true,
"Secondary",
"Small",
false
)
y.Container.AnchorPoint=Vector2.new(0.5,1)
y.Container.Position=UDim2.new(0.5,0,0,-8)
end

function m.Lock(z)
m.Locked=true
t=false
return m.SliderFrame:Lock(m.LockedTitle)
end
function m.Unlock(z)
m.Locked=false
t=true
return m.SliderFrame:Unlock()
end

if m.Locked then
m:Lock()
end


local z=l.Tab.UIElements.ContainerFrame

function m.Set(A,B,C)
if t then
if
not m.IsFocusing
and not j
and(
not C
or(
C.UserInputType==Enum.UserInputType.MouseButton1
or C.UserInputType==Enum.UserInputType.Touch
)
)
then
if C then
n=(C.UserInputType==Enum.UserInputType.Touch)
z.ScrollingEnabled=false
j=true

local D=n and C.Position.X or d:GetMouseLocation().X
local E=math.clamp(
(D-m.UIElements.SliderIcon.AbsolutePosition.X)
/m.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
B=CalculateValue(m.Value.Min+E*(m.Value.Max-m.Value.Min))
B=math.clamp(B,m.Value.Min or 0,m.Value.Max or 100)

if B~=r then
g(m.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new((B-m.Value.Min)/(m.Value.Max-m.Value.Min),0,1,0)}):Play()
m.UIElements.SliderContainer.TextBox.Text=FormatValue(B)
if y then
y.TitleFrame.Text=FormatValue(B)
end
m.Value.Default=FormatValue(B)
r=B
e.SafeCallback(m.Callback,FormatValue(B))
end

o=e.AddSignal(d.InputChanged,function(F)
if F.UserInputType~=Enum.UserInputType.MouseMovement and F~=C then return end
local G=n and C.Position.X or d:GetMouseLocation().X
local H=math.clamp(
(G-m.UIElements.SliderIcon.AbsolutePosition.X)
/m.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
B=CalculateValue(m.Value.Min+H*(m.Value.Max-m.Value.Min))

if B~=r then
g(m.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new((B-m.Value.Min)/(m.Value.Max-m.Value.Min),0,1,0)}):Play()
m.UIElements.SliderContainer.TextBox.Text=FormatValue(B)
if y then
y.TitleFrame.Text=FormatValue(B)
end
m.Value.Default=FormatValue(B)
r=B
e.SafeCallback(m.Callback,FormatValue(B))
end
end)


p=e.AddSignal(d.InputEnded,function(F)
if
(
F.UserInputType==Enum.UserInputType.MouseButton1
or F.UserInputType==Enum.UserInputType.Touch
)and C==F
then
e.ReleaseSignal(o)
e.ReleaseSignal(p)
j=false
z.ScrollingEnabled=true

l.WindUI.CurrentInput=nil

if l.Window.NewElements then
g(m.UIElements.SliderIcon.Frame.Thumb,0.2,{
ImageTransparency=0,
Size=UDim2.new(
0,
l.Window.NewElements and(m.ThumbSize*2)or(m.ThumbSize+2),
0,
l.Window.NewElements and(m.ThumbSize+4)or(m.ThumbSize+2)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
if y then
y:Close(false)
end
end
end)
else
B=math.clamp(B,m.Value.Min or 0,m.Value.Max or 100)

local D=math.clamp(
(B-(m.Value.Min or 0))/((m.Value.Max or 100)-(m.Value.Min or 0)),
0,
1
)
B=CalculateValue(m.Value.Min+D*(m.Value.Max-m.Value.Min))

if B~=r then
g(m.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new((B-m.Value.Min)/(m.Value.Max-m.Value.Min),0,1,0)}):Play()
m.UIElements.SliderContainer.TextBox.Text=FormatValue(B)
if y then
y.TitleFrame.Text=FormatValue(B)
end
m.Value.Default=FormatValue(B)
r=B
e.SafeCallback(m.Callback,FormatValue(B))
end
end
end
end
end

function m.SetMax(A,B)
m.Value.Max=B

local C=tonumber(m.Value.Default)or r
if C>B then
m:Set(B)
else
local D=
math.clamp((C-(m.Value.Min or 0))/(B-(m.Value.Min or 0)),0,1)
g(m.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(D,0,1,0)}):Play()
end
end

function m.SetMin(A,B)
m.Value.Min=B

local C=tonumber(m.Value.Default)or r
if C<B then
m:Set(B)
else
local D=math.clamp((C-B)/((m.Value.Max or 100)-B),0,1)
g(m.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(D,0,1,0)}):Play()
end
end

e.AddSignal(m.UIElements.SliderContainer.TextBox.FocusLost,function(A)
local B=tonumber(m.UIElements.SliderContainer.TextBox.Text)
if B then
m:Set(B)
else
m.UIElements.SliderContainer.TextBox.Text=FormatValue(r)
if y then
y.TitleFrame.Text=FormatValue(r)
end
end
end)

local A=l.WindUI.GenerateGUID()

e.AddSignal(m.UIElements.SliderContainer.InputBegan,function(B)
if m.Locked or j then
return
end
if
B.UserInputType==Enum.UserInputType.MouseButton1
or B.UserInputType==Enum.UserInputType.Touch
then
if l.WindUI.CurrentInput and l.WindUI.CurrentInput~=A then
return
end
l.WindUI.CurrentInput=A

m:Set(q,B)


if l.Window.NewElements then
g(m.UIElements.SliderIcon.Frame.Thumb,0.24,{
ImageTransparency=0.85,
Size=UDim2.new(
0,
(l.Window.NewElements and(m.ThumbSize*2)or m.ThumbSize)+8,
0,
m.ThumbSize+8
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if y then
y:Open()
end

end
end)

return m.__type,m
end

return h end function a.E()

local b=a.load'e'
local d=b.New
local e=b.Tween

local f={}

local function ToFiniteNumber(g)
local h=tonumber(g)
if h==nil or h~=h or math.abs(h)==math.huge then
return nil
end

return h
end

local function FormatNumber(g)
if g%1==0 then
return tostring(g)
end

return tostring(tonumber(string.format("%.2f",g)))
end

function f.New(g,h)
local j=typeof(h.Value)=="table"and h.Value or{}
local k=ToFiniteNumber(j.Min)or ToFiniteNumber(h.Min)or 0
local l=ToFiniteNumber(j.Max)or ToFiniteNumber(h.Max)or 100

if k>l then
k,l=l,k
end

local m=typeof(h.Value)=="number"and h.Value
or ToFiniteNumber(j.Default)
or ToFiniteNumber(h.Default)
or k
m=ToFiniteNumber(m)or k

local n=h.Indeterminate==true

local o=h.ShowValue
if o==nil then
o=not n
end

local p=math.max(ToFiniteNumber(h.ValueWidth)or 44,0)

local q={
__type="ProgressBar",
Title=h.Title or"Progress",
Desc=h.Desc or nil,
Value={
Min=k,
Max=l,
Default=math.clamp(m,k,l),
},
ShowValue=o,
DisplayMode=h.DisplayMode or"Percent",
Format=h.Format,
Animate=h.Animate~=false,
AnimationDuration=math.max(ToFiniteNumber(h.AnimationDuration)or 0.15,0),
Indeterminate=n,
IndeterminateText=h.IndeterminateText or"",
Speed=math.max(ToFiniteNumber(h.Speed)or 1,0.01),
ControlGap=math.max(ToFiniteNumber(h.ControlGap)or 16,0),
UIElements={},

Width=math.max(ToFiniteNumber(h.Width)or 160,0),
ValueWidth=p,
}

local function GetRatio(r)
if q.Value.Max==q.Value.Min then
return r>=q.Value.Max and 1 or 0
end

return math.clamp((r-q.Value.Min)/(q.Value.Max-q.Value.Min),0,1)
end

local function GetValueText(r,s)
if q.Indeterminate then
return tostring(q.IndeterminateText)
end

local t=s*100

if typeof(q.Format)=="function"then
local u,v=
pcall(q.Format,r,t,q.Value.Min,q.Value.Max)

if u and v~=nil then
return tostring(v)
end
end

if q.DisplayMode=="Value"then
return FormatNumber(r)
elseif q.DisplayMode=="Fraction"then
return FormatNumber(r).."/"..FormatNumber(q.Value.Max)
end

return tostring(math.floor(t+0.5)).."%"
end

q.ProgressBarFrame=a.load'x'{
Title=q.Title,
Desc=q.Desc,
Parent=h.Parent,
TextOffset=q.Width+q.ControlGap,
Hover=false,
Tab=h.Tab,
Index=h.Index,
Window=h.Window,
ElementTable=q,
ParentConfig=h,
Tags=h.Tags,
}

q.UIElements.Fill=b.NewRoundFrame(99,"Squircle",{
Name="Fill",
Size=q.Indeterminate and UDim2.new(0.3,0,1,0)
or UDim2.new(GetRatio(q.Value.Default),0,1,0),
Position=q.Indeterminate and UDim2.new(-0.3,0,0,0)or UDim2.new(0,0,0,0),
ThemeTag={
ImageColor3="ProgressBar",
},
})

q.UIElements.Bar=b.NewRoundFrame(99,"Squircle",{
Name="Bar",
Size=UDim2.new(1,q.ShowValue and-(q.ValueWidth+8)or 0,0,6),
ClipsDescendants=true,
ImageTransparency=0.9,
ThemeTag={
ImageColor3="ProgressBarTrack",
ImageTransparency="ProgressBarTrackTransparency",
},
},{
q.UIElements.Fill,
})

q.UIElements.Value=d("TextLabel",{
Name="Value",
Size=UDim2.new(0,q.ValueWidth,0,20),
BackgroundTransparency=1,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Text=GetValueText(q.Value.Default,GetRatio(q.Value.Default)),
TextSize=14,
TextTransparency=0.25,
TextTruncate="AtEnd",
TextXAlignment="Right",
Visible=q.ShowValue,
ThemeTag={
TextColor3="ProgressBarText",
},
})

q.UIElements.Container=d("Frame",{
Name="ProgressBarContainer",
Size=UDim2.new(0,q.Width,0,36),
Position=UDim2.new(1,0,h.Window.NewElements and 0 or 0.5,0),
AnchorPoint=Vector2.new(1,h.Window.NewElements and 0 or 0.5),
BackgroundTransparency=1,
Parent=q.ProgressBarFrame.UIElements.Main,
},{
d("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
HorizontalAlignment="Right",
VerticalAlignment="Center",
}),
q.UIElements.Bar,
q.UIElements.Value,
})

if q.Indeterminate then
local r=e(
q.UIElements.Fill,
1/q.Speed,
{Position=UDim2.new(1,0,0,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,-1

)
b.AddSignal(q.UIElements.Bar.Destroying,function()
r:Cancel()
end)
r:Play()
end

local function Update(r,s)
local t=ToFiniteNumber(r)
if t==nil then
return q.Value.Default
end

t=math.clamp(t,q.Value.Min,q.Value.Max)
q.Value.Default=t

local u=GetRatio(t)
local v=UDim2.new(u,0,1,0)

if q.UIElements.Fill and not q.Indeterminate then
if s or not q.Animate or q.AnimationDuration<=0 then
q.UIElements.Fill.Size=v
else
e(
q.UIElements.Fill,
q.AnimationDuration,
{Size=v},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end

q.UIElements.Value.Text=GetValueText(t,u)

return t
end

function q.Set(r,s)
return Update(s,false)
end

function q.Get(r)
return q.Value.Default
end

function q.GetPercentage(r)
return GetRatio(q.Value.Default)*100
end

function q.SetRange(r,s,t)
s=ToFiniteNumber(s)
t=ToFiniteNumber(t)

if s==nil or t==nil then
return q.Value.Min,q.Value.Max
end

if s>t then
s,t=t,s
end

q.Value.Min=s
q.Value.Max=t
Update(q.Value.Default,false)

return s,t
end

function q.SetMin(r,s)
s=ToFiniteNumber(s)
if s==nil then
return q.Value.Min
end

q:SetRange(s,math.max(s,q.Value.Max))
return q.Value.Min
end

function q.SetMax(r,s)
s=ToFiniteNumber(s)
if s==nil then
return q.Value.Max
end

q:SetRange(math.min(q.Value.Min,s),s)
return q.Value.Max
end

Update(q.Value.Default,true)

return q.__type,q
end

return f end function a.F()

local b=(cloneref or clonereference or function(b)
return b
end)

local d=b(game:GetService"UserInputService")

local e=a.load'e'
local f=e.New local g=
e.Tween

local h={
UICorner=6,
UIPadding=8,
}

local j=a.load'r'.New

function h.New(k,l)
local function NormalizeKeyCode(m)
if typeof(m)=="EnumItem"then
return m.Name
elseif type(m)=="string"then
return m
else
return"F"
end
end

local m={
__type="Keybind",
Title=l.Title or"Keybind",
Desc=l.Desc or nil,
Locked=l.Locked or false,
LockedTitle=l.LockedTitle,
Value=NormalizeKeyCode(l.Value)or"F",
Callback=l.Callback or function()end,
CanChange=l.CanChange~=false,
Blacklist=l.Blacklist or{},
Picking=false,
UIElements={},
}

local n={}

for o,p in next,m.Blacklist do
table.insert(n,Enum.KeyCode[NormalizeKeyCode(p)])
end
table.insert(n,Enum.KeyCode[NormalizeKeyCode"Escape"])

local o=true

m.KeybindFrame=a.load'x'{
Title=m.Title,
Desc=m.Desc,
Parent=l.Parent,
TextOffset=85,
Hover=m.CanChange,
Tab=l.Tab,
Index=l.Index,
Window=l.Window,
ElementTable=m,
ParentConfig=l,
Tags=l.Tags,
}

m.UIElements.Keybind=j(
m.Value,
nil,
m.KeybindFrame.UIElements.Main,
nil,
l.Window.NewElements and 12 or 10
)

m.UIElements.Keybind.Size=
UDim2.new(0,24+m.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
m.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
m.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)
m.UIElements.Keybind.Interactable=false

f("UIScale",{
Parent=m.UIElements.Keybind,
Scale=0.85,
})

e.AddSignal(
m.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",
function()
m.UIElements.Keybind.Size=
UDim2.new(0,24+m.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
end
)

function m.Lock(p)
m.Locked=true
o=false
return m.KeybindFrame:Lock(m.LockedTitle)
end
function m.Unlock(p)
m.Locked=false
o=true
return m.KeybindFrame:Unlock()
end

function m.Set(p,q)
local r=NormalizeKeyCode(q)
m.Value=r
m.UIElements.Keybind.Frame.Frame.TextLabel.Text=r
end

if m.Locked then
m:Lock()
end

local p

e.AddSignal(m.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if o and not m.Picking then
if m.CanChange then
m.Picking=true
l.WindUI.CapturingKey=true
m.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."



local q
q=e.AddSignal(d.InputBegan,function(r)
local s

if r.UserInputType==Enum.UserInputType.Keyboard then
if r.KeyCode==Enum.KeyCode.Escape then
m.Picking=false;l.WindUI.CapturingKey=false
m.UIElements.Keybind.Frame.Frame.TextLabel.Text=m.Value
q:Disconnect();return
end
if table.find(n,r.KeyCode)then
s=nil
return
else
s=r.KeyCode.Name
end
elseif
r.UserInputType==Enum.UserInputType.MouseButton1
and not table.find(n,"MouseLeftButton")
then
s="MouseLeftButton"
elseif
r.UserInputType==Enum.UserInputType.MouseButton2
and not table.find(n,"MouseRightButton")
then
s="MouseRightButton"
end

if p then
p:Disconnect()
end

p=e.AddSignal(d.InputEnded,function(t)
if
s
and(
t.KeyCode.Name==s
or s=="MouseLeft"and t.UserInputType==Enum.UserInputType.MouseButton1
or s=="MouseRight"and t.UserInputType==Enum.UserInputType.MouseButton2
)
then
m.Picking=false
l.WindUI.CapturingKey=false

m.UIElements.Keybind.Frame.Frame.TextLabel.Text=s
m.Value=s
if l.OnChanged then e.SafeCallback(l.OnChanged,s)end

q:Disconnect()
p:Disconnect()
end
end)
end)
end
end
end)

e.AddSignal(d.InputBegan,function(q,r)
if d:GetFocusedTextBox()then
return
end
if not o then
return
end
if m.Picking then
return
end

if q.UserInputType==Enum.UserInputType.Keyboard then
if q.KeyCode.Name==m.Value then
e.SafeCallback(m.Callback,q.KeyCode.Name)
end
elseif q.UserInputType==Enum.UserInputType.MouseButton1 and m.Value=="MouseLeft"then
e.SafeCallback(m.Callback,"MouseLeft")
elseif q.UserInputType==Enum.UserInputType.MouseButton2 and m.Value=="MouseRight"then
e.SafeCallback(m.Callback,"MouseRight")
end
end)

return m.__type,m
end

return h end function a.G()

local b={}

local d=a.load'e'
local e=d.New local f=
d.Tween

function b.New(g,h,j,k,l,m,n,o,p)
k=k or"Input"
local q=n or 10
local r
local s=d.Icon(h)
if h and h~=""and s then
r=e("ImageLabel",{
Image=s[1],
ImageRectSize=s[2].ImageRectSize,
ImageRectOffset=s[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local t=k=="Textarea"

local u=e("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(d.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,r and-29 or 0,1,0),
PlaceholderText=g,
ClearTextOnFocus=o or false,
ClipsDescendants=true,
TextWrapped=t,
MultiLine=t,
TextXAlignment="Left",
TextYAlignment=k~="Textarea"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local v=e("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=j,
BackgroundTransparency=1,
},{
e("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
d.NewRoundFrame(q,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not p and d.NewRoundFrame(q-1,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0.8,
})or nil,
d.NewRoundFrame(q,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
e("UIPadding",{
PaddingTop=UDim.new(0,k~="Textarea"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,k~="Textarea"and 0 or 12),
}),
e("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=k~="Textarea"and"Center"or"Top",
HorizontalAlignment="Left",
}),
r,
u,
}),
}),
})










if m then
d.AddSignal(u:GetPropertyChangedSignal"Text",function()
if l then
d.SafeCallback(l,u.Text)
end
end)
else
d.AddSignal(u.FocusLost,function()
if l then
d.SafeCallback(l,u.Text)
end
end)
end

return v
end

return b end function a.H()

local b=a.load'e'local d=
b.New local e=
b.Tween

local f={
UICorner=8,
UIPadding=8,
}local g=a.load'n'

.New
local h=a.load'G'.New

function f.New(j,k)
local l={
__type="Input",
Title=k.Title or"Input",
Desc=k.Desc or nil,
Type=k.Type or"Input",
Locked=k.Locked or false,
LockedTitle=k.LockedTitle,
InputIcon=k.InputIcon or false,
Placeholder=k.Placeholder or"Enter Text...",
Value=k.Value or"",
Callback=k.Callback or function()end,
ClearTextOnFocus=k.ClearTextOnFocus or false,
UIElements={},

Width=150,
}

local m=true

l.InputFrame=a.load'x'{
Title=l.Title,
Desc=l.Desc,
Parent=k.Parent,
TextOffset=l.Width,
Hover=false,
Tab=k.Tab,
Index=k.Index,
Window=k.Window,
ElementTable=l,
ParentConfig=k,
Tags=k.Tags,
}

local n=h(
l.Placeholder,
l.InputIcon,
l.Type=="Textarea"and l.InputFrame.UIElements.Container or l.InputFrame.UIElements.Main,
l.Type,
function(n)
l:Set(n,true)
end,
nil,
k.Window.NewElements and 12 or 10,
l.ClearTextOnFocus
)

if l.Type~="Textarea"then
n.Size=UDim2.new(0,l.Width,0,36)
n.Position=UDim2.new(1,0,k.Window.NewElements and 0 or 0.5,0)
n.AnchorPoint=Vector2.new(1,k.Window.NewElements and 0 or 0.5)
else
n.Size=UDim2.new(1,0,0,148)
end






function l.Lock(o)
l.Locked=true
m=false
return l.InputFrame:Lock(l.LockedTitle)
end
function l.Unlock(o)
l.Locked=false
m=true
return l.InputFrame:Unlock()
end

function l.Set(o,p,q)
if m then
l.Value=p
b.SafeCallback(l.Callback,p)

if not q then
n.Frame.Frame.TextBox.Text=p
end
end
end

function l.SetPlaceholder(o,p)
n.Frame.Frame.TextBox.PlaceholderText=p
l.Placeholder=p
end

l:Set(l.Value)

if l.Locked then
l:Lock()
end

return l.__type,l
end

return f end function a.I()

local b=a.load'e'
local f=b.New

local g={}

function g.New(h,j)
local k=f("Frame",{
Size=j.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.35,
ThemeTag={
BackgroundColor3="Divider"
}
})
local l=f("Frame",{
Parent=j.Parent,
Size=j.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
k
})

return"Divider",{__type="Divider",ElementFrame=l}
end

return g end function a.J()
local b={}

local f=(cloneref or clonereference or function(f)
return f
end)

local g=f(game:GetService"UserInputService")
local h=f(game:GetService"Players").LocalPlayer:GetMouse()local j=
f(game:GetService"Workspace").CurrentCamera local k=

workspace.CurrentCamera

local l=a.load'G'.New

local m=a.load'e'
local n=m.New
local o=m.Tween

local p=0.67

function b.New(q,r,s,t)
local u={}

if not r.Callback then
t="Menu"
end

r.UIElements.UIListLayout=n("UIListLayout",{
Padding=UDim.new(0,s.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})

r.UIElements.Menu=m.NewRoundFrame(s.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="DropdownBackground",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
n("UIPadding",{
PaddingTop=UDim.new(0,s.MenuPadding),
PaddingLeft=UDim.new(0,s.MenuPadding),
PaddingRight=UDim.new(0,s.MenuPadding),
PaddingBottom=UDim.new(0,s.MenuPadding),
}),
n("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,s.MenuPadding),
}),
n("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,r.SearchBarEnabled and-s.MenuPadding-s.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
n("UICorner",{
CornerRadius=UDim.new(0,s.MenuCorner-s.MenuPadding),
}),
n("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
r.UIElements.UIListLayout,
}),
}),
})

r.UIElements.MenuCanvas=n("Frame",{
Size=UDim2.new(0,r.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=q.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
r.UIElements.Menu,
n("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})

local function RecalculateCanvasSize()
r.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,r.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function RecalculateListSize()
local v=q.WindUI.DropdownGui.AbsoluteSize.Y

local w=r.UIElements.UIListLayout.AbsoluteContentSize.Y
local x=r.SearchBarEnabled and(s.SearchBarHeight+(s.MenuPadding*3))
or(s.MenuPadding*2)
local y=w+x

if y>v then
r.UIElements.MenuCanvas.Size=
UDim2.fromOffset(r.UIElements.MenuCanvas.AbsoluteSize.X,v)
else
r.UIElements.MenuCanvas.Size=
UDim2.fromOffset(r.UIElements.MenuCanvas.AbsoluteSize.X,y)
end
end

local function UpdatePosition()
local v=r.UIElements.Dropdown or r.DropdownFrame.UIElements.Main
local w=r.UIElements.MenuCanvas
local x=q.WindUI.DropdownGui.AbsoluteSize
local y=6
local z=math.clamp(v.AbsolutePosition.X+v.AbsoluteSize.X,w.AbsoluteSize.X+y,math.max(w.AbsoluteSize.X+y,x.X-y))
local A=v.AbsolutePosition.Y+v.AbsoluteSize.Y+y
if A+w.AbsoluteSize.Y>x.Y-y then A=v.AbsolutePosition.Y-w.AbsoluteSize.Y-y end
A=math.clamp(A,y,math.max(y,x.Y-w.AbsoluteSize.Y-y))
w.Position=UDim2.fromOffset(z,A)
end

local v

function u.Display(w)
local x=r.Values
local y=""

if r.Multi then
local z={}
if typeof(r.Value)=="table"then
for A,B in ipairs(r.Value)do
local C=typeof(B)=="table"and B.Title or B
z[C]=true
end
end

for A,B in ipairs(x)do
local C=typeof(B)=="table"and B.Title or B
if z[C]then
y=y..C..", "
end
end

if#y>0 then
y=y:sub(1,#y-2)
end
else
y=typeof(r.Value)=="table"and(r.Value.Title or r.Value[1])
or r.Value
or""
end

if r.UIElements.Dropdown then
r.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(y==""and"--"or y)
end
end

local function Callback(w)
u:Display()
if r.Locked then
return
end

if r.Callback then
m.Spawn(function()
if r.Locked then
return
end
m.SafeCallback(r.Callback,r.Value)
end)
else
m.Spawn(function()
if r.Locked then
return
end
m.SafeCallback(w)
end)
end
end

function u.LockValues(w,x)
if not x then
return
end

for y,z in next,r.Tabs do
if z and z.UIElements and z.UIElements.TabItem then
local A=z.Name
local B=false

for C,D in next,x do
if A==D then
B=true
break
end
end

if B then
o(z.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

o(z.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if z.UIElements.TabIcon then
o(z.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end

z.UIElements.TabItem.Active=false
z.Locked=true
else
if z.Selected then
o(z.UIElements.TabItem,0.1,{ImageTransparency=p}):Play()

o(z.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if z.UIElements.TabIcon then
o(z.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
o(z.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

o(
z.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=t=="Dropdown"and 0.4 or 0.05}
):Play()
if z.UIElements.TabIcon then
o(
z.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=t=="Dropdown"and 0.2 or 0}
):Play()
end
end

z.UIElements.TabItem.Active=true
z.Locked=false
end
end
end
end

function u.Refresh(w,x)
if q.Window.Destroyed then
return
end

for y,z in next,r.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not z:IsA"UIListLayout"then
z:Destroy()
end
end

r.Tabs={}

if r.SearchBarEnabled then
if not v then
v=l("Search...","search",r.UIElements.Menu,nil,function(y)
for z,A in next,r.Tabs do
if string.find(string.lower(A.Name),string.lower(y),1,true)then
A.UIElements.TabItem.Visible=true
else
A.UIElements.TabItem.Visible=false
end
RecalculateListSize()
RecalculateCanvasSize()
end
end,true)
v.Size=UDim2.new(1,0,0,s.SearchBarHeight)
v.Position=UDim2.new(0,0,0,0)
v.Name="SearchBar"
end
end

for y,z in next,x do
if z.Type~="Divider"then
local A={
Name=typeof(z)=="table"and z.Title or z,
Desc=typeof(z)=="table"and z.Desc or nil,
Icon=typeof(z)=="table"and z.Icon or nil,
IconSize=typeof(z)=="table"and z.IconSize or nil,
Original=z,
Selected=false,
Locked=typeof(z)=="table"and z.Locked or false,
UIElements={},
}
local B
if A.Icon then
B=m.Image(A.Icon,A.Icon,0,q.Window.Folder,"Dropdown",true)
B.Size=
UDim2.new(0,A.IconSize or s.TabIcon,0,A.IconSize or s.TabIcon)
B.ImageLabel.ImageTransparency=t=="Dropdown"and 0.2 or 0
A.UIElements.TabIcon=B
end
A.UIElements.TabItem=m.NewRoundFrame(
s.MenuCorner-s.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=A.Desc and"Y",
ImageTransparency=1,
Parent=r.UIElements.Menu.Frame.ScrollingFrame,

ThemeTag={
ImageColor3="DropdownTabBackground",
},
Active=not A.Locked,
},
{
m.NewRoundFrame(s.MenuCorner-s.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=1,
Name="Highlight",
},{













}),
n("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
n("UIListLayout",{
Padding=UDim.new(0,s.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
n("UIPadding",{
PaddingTop=UDim.new(0,s.TabPadding),
PaddingLeft=UDim.new(0,s.TabPadding),
PaddingRight=UDim.new(0,s.TabPadding),
PaddingBottom=UDim.new(0,s.TabPadding),
}),
n("UICorner",{
CornerRadius=UDim.new(0,s.MenuCorner-s.MenuPadding),
}),
B,
n("Frame",{
Size=UDim2.new(1,B and-s.TabPadding-s.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
n("TextLabel",{
Text=A.Name,
TextXAlignment="Left",
FontFace=Font.new(m.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=t=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
n("TextLabel",{
Text=A.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(m.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=t=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=A.Desc and true or false,
Name="Desc",
}),
n("UIListLayout",{
Padding=UDim.new(0,s.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)

if A.Locked then
A.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if A.UIElements.TabIcon then
A.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end

if r.Multi and typeof(r.Value)=="string"then
for C,D in next,r.Values do
if typeof(D)=="table"then
if D.Title==r.Value then
r.Value={D}
end
else
if D==r.Value then
r.Value={r.Value}
end
end
end
end

if r.Multi then
local C=false
if typeof(r.Value)=="table"then
for D,E in ipairs(r.Value)do
local F=typeof(E)=="table"and E.Title or E
if F==A.Name then
C=true
break
end
end
end
A.Selected=C
else
local C=typeof(r.Value)=="table"and r.Value.Title or r.Value
A.Selected=C==A.Name
end

if A.Selected and not A.Locked then
A.UIElements.TabItem.ImageTransparency=p

A.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if A.UIElements.TabIcon then
A.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end

r.Tabs[y]=A

u:Display()

if t=="Dropdown"then
m.AddSignal(A.UIElements.TabItem.MouseButton1Click,function()
if r.Locked or A.Locked then
return
end

if r.Multi then
if not A.Selected then
A.Selected=true
o(
A.UIElements.TabItem,
0.1,
{ImageTransparency=p}
):Play()

o(A.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if A.UIElements.TabIcon then
o(A.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(r.Value,A.Original)
else
if not r.AllowNone and#r.Value==1 then
return
end
A.Selected=false
o(A.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

o(A.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if A.UIElements.TabIcon then
o(A.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for C,D in next,r.Value do
if typeof(D)=="table"and(D.Title==A.Name)or(D==A.Name)then
table.remove(r.Value,C)
break
end
end
end
else
for C,D in next,r.Tabs do
o(D.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

o(
D.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=0.4}
):Play()
if D.UIElements.TabIcon then
o(D.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
D.Selected=false
end
A.Selected=true
o(A.UIElements.TabItem,0.1,{ImageTransparency=p}):Play()

o(A.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if A.UIElements.TabIcon then
o(A.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
r.Value=A.Original
end
Callback()
end)
elseif t=="Menu"then
if not A.Locked then
m.AddSignal(A.UIElements.TabItem.MouseEnter,function()
o(A.UIElements.TabItem,0.08,{ImageTransparency=p}):Play()
end)
m.AddSignal(A.UIElements.TabItem.InputEnded,function()
o(A.UIElements.TabItem,0.08,{ImageTransparency=1}):Play()
end)
end
m.AddSignal(A.UIElements.TabItem.MouseButton1Click,function()
if r.Locked or A.Locked then
return
end
Callback(z.Callback or function()end)
end)
end

RecalculateCanvasSize()
RecalculateListSize()
else a.load'I'
:New{Parent=r.UIElements.Menu.Frame.ScrollingFrame}
end
end










r.UIElements.MenuCanvas.Size=UDim2.new(
0,
r.MenuWidth+6+6+5+5+18+6+6,
r.UIElements.MenuCanvas.Size.Y.Scale,
r.UIElements.MenuCanvas.Size.Y.Offset
)
Callback()

r.Values=x
end

u:Refresh(r.Values)

function u.Select(w,x)
if x then
r.Value=x
else
if r.Multi then
r.Value={}
else
r.Value=nil
end
end
u:Refresh(r.Values)
end

RecalculateListSize()
RecalculateCanvasSize()

local w=0
function u.Open(x)
if r.Locked or not q.Window.CanDropdown then return end
w+=1
local y=r.UIElements.MenuCanvas.Visible
r.Opened=true
r.UIElements.Menu.Visible=true
r.UIElements.MenuCanvas.Visible=true
r.UIElements.MenuCanvas.Active=true
if not y then r.UIElements.Menu.Size=UDim2.new(1,0,0,0)end
RecalculateListSize()
UpdatePosition()
o(r.UIElements.Menu,0.18,{Size=UDim2.fromScale(1,1),ImageTransparency=0}):Play()
end
function u.Close(x)
w+=1;local y=w
r.Opened=false
o(r.UIElements.Menu,0.14,{Size=UDim2.new(1,0,0,0),ImageTransparency=1}):Play()
m.Delay(m.ReducedMotion and 0 or 0.14/m.AnimationSpeed,function()
if y~=w or r.Opened then return end
r.UIElements.Menu.Visible=false
r.UIElements.MenuCanvas.Visible=false
r.UIElements.MenuCanvas.Active=false
end)
end

m.AddSignal(
(
r.UIElements.Dropdown and r.UIElements.Dropdown.MouseButton1Click
or r.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
u:Open()
end
)

m.AddSignal(g.InputBegan,function(x)
if
x.UserInputType==Enum.UserInputType.MouseButton1
or x.UserInputType==Enum.UserInputType.Touch
then
local y=r.UIElements.MenuCanvas
local z,A=y.AbsolutePosition,y.AbsoluteSize

local B=r.UIElements.Dropdown or r.DropdownFrame.UIElements.Main
local C=B.AbsolutePosition
local D=B.AbsoluteSize

local E=h.X>=C.X
and h.X<=C.X+D.X
and h.Y>=C.Y
and h.Y<=C.Y+D.Y

local F=h.X>=z.X
and h.X<=z.X+A.X
and h.Y>=z.Y
and h.Y<=z.Y+A.Y

if q.Window.CanDropdown and r.Opened and not E and not F then
u:Close()
end
end
end)

m.AddSignal(
r.UIElements.Dropdown and r.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or r.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)

return u
end

return b end function a.K()

local b=(cloneref or clonereference or function(b)
return b
end)

b(game:GetService"UserInputService")
b(game:GetService"Players").LocalPlayer:GetMouse()local f=
b(game:GetService"Workspace").CurrentCamera

local g=a.load'e'
local h=g.New local k=
g.Tween

local l=a.load'r'.New local m=a.load'G'
.New
local n=a.load'J'.New local o=

workspace.CurrentCamera

local p={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function p.New(q,r)
local s={
__type="Dropdown",
Title=r.Title or"Dropdown",
Desc=r.Desc or nil,
Locked=r.Locked or false,
LockedTitle=r.LockedTitle,
Values=r.Values or{},
MenuWidth=r.MenuWidth or 180,
Value=r.Value,
AllowNone=r.AllowNone,
SearchBarEnabled=r.SearchBarEnabled or false,
Multi=r.Multi,
Callback=r.Callback or nil,

UIElements={},

Opened=false,
Tabs={},

Width=150,
}

if s.Multi and not s.Value then
s.Value={}
end
if s.Values and typeof(s.Value)=="number"then
s.Value=s.Values[s.Value]
end

s.DropdownFrame=a.load'x'{
Title=s.Title,
Desc=s.Desc,
Parent=r.Parent,
TextOffset=s.Callback and s.Width or 20,
Hover=not s.Callback and true or false,
Tab=r.Tab,
Index=r.Index,
Window=r.Window,
ElementTable=s,
ParentConfig=r,
Tags=r.Tags,
}

if s.Callback then
s.UIElements.Dropdown=
l("",nil,s.DropdownFrame.UIElements.Main,nil,r.Window.NewElements and 12 or 10)

s.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
s.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,s.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

s.UIElements.Dropdown.Size=UDim2.new(0,s.Width,0,36)
s.UIElements.Dropdown.Position=UDim2.new(1,0,r.Window.NewElements and 0 or 0.5,0)
s.UIElements.Dropdown.AnchorPoint=Vector2.new(1,r.Window.NewElements and 0 or 0.5)





end

s.DropdownMenu=n(r,s,p,"Dropdown")

s.Display=s.DropdownMenu.Display
s.Refresh=s.DropdownMenu.Refresh
s.Select=s.DropdownMenu.Select
s.Open=s.DropdownMenu.Open
s.Close=s.DropdownMenu.Close

local t=g.Icon"chevrons-up-down"
h("ImageLabel",{
Image=t and t[1],
ImageRectOffset=t and t[2]and t[2].ImageRectPosition,
ImageRectSize=t and t[2]and t[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,s.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=s.UIElements.Dropdown and s.UIElements.Dropdown.Frame
or s.DropdownFrame.UIElements.Main,
})

function s.Lock(u)
s.Locked=true
if s.Opened or s.UIElements.MenuCanvas.Visible then
s:Close()
end
return s.DropdownFrame:Lock(s.LockedTitle)
end
function s.Unlock(u)
s.Locked=false
return s.DropdownFrame:Unlock()
end

if s.Locked then
s:Lock()
end

return s.__type,s
end

return p end function a.L()




local b={}
local g={
lua={
"and",
"break",
"or",
"else",
"elseif",
"if",
"then",
"until",
"repeat",
"while",
"do",
"for",
"in",
"end",
"local",
"return",
"function",
"export",
},
rbx={
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators={
"#",
"+",
"-",
"*",
"%",
"/",
"^",
"=",
"~",
"=",
"<",
">",
},
}

local h={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}

local function createKeywordSet(l)
local n={}
for o,p in ipairs(l)do
n[p]=true
end
return n
end

local l=createKeywordSet(g.lua)
local n=createKeywordSet(g.rbx)
local o=createKeywordSet(g.operators)

local function getHighlight(p,q)
local r=p[q]

if h[r.."_color"]then
return h[r.."_color"]
end

if tonumber(r)then
return h.numbers
elseif r=="nil"then
return h.null
elseif r:sub(1,2)=="--"then
return h.comment
elseif o[r]then
return h.operator
elseif l[r]then
return h.lua
elseif n[r]then
return h.rbx
elseif r:sub(1,1)=='"'or r:sub(1,1)=="'"then
return h.str
elseif r=="true"or r=="false"then
return h.boolean
end

if p[q+1]=="("then
if p[q-1]==":"then
return h.self_call
end

return h.call
end

if p[q-1]=="."then
if p[q-2]=="Enum"then
return h.rbx
end

return h.local_property
end
end

function b.run(p,q)
if q~=nil then
for r,s in next,q do
h[r]=s
end
end

local r={}
local s=""

local t=false
local u=false
local v=false

for w=1,#p do
local x=p:sub(w,w)

if u then
if x=="\n"and not v then
table.insert(r,s)
table.insert(r,x)
s=""

u=false
elseif p:sub(w-1,w)=="]]"and v then
s=s.."]"

table.insert(r,s)
s=""

u=false
v=false
else
s=s..x
end
elseif t then
if x==t and p:sub(w-1,w-1)~="\\"or x=="\n"then
s=s..x
t=false
else
s=s..x
end
else
if p:sub(w,w+1)=="--"then
table.insert(r,s)
s="-"
u=true
v=p:sub(w+2,w+3)=="[["
elseif x=='"'or x=="'"then
table.insert(r,s)
s=x
t=x
elseif o[x]then
table.insert(r,s)
table.insert(r,x)
s=""
elseif x:match"[%w_]"then
s=s..x
else
table.insert(r,s)
table.insert(r,x)
s=""
end
end
end

table.insert(r,s)

local w={}

for x,y in ipairs(r)do
local z=getHighlight(r,x)

if z then
local A=string.format(
'<font color = "#%s">%s</font>',
z:ToHex(),
y:gsub("<","&lt;"):gsub(">","&gt;")
)

table.insert(w,A)
else
table.insert(w,y)
end
end

return table.concat(w)
end

return b end function a.M()

local b={}

local g=a.load'e'
local h=g.New
local l=g.Tween

local n=a.load'L'

function b.New(o,p,q,r,s)
local t={
Radius=p.ElementConfig.UICorner,
Padding=p.NewElements and p.ElementConfig.UIPadding+4 or p.ElementConfig.UIPadding,

CodeFrame=nil,
}

local u=h("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=o.CodeSize,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
h("UIPadding",{
PaddingTop=UDim.new(0,t.Padding+3),
PaddingLeft=UDim.new(0,t.Padding+3),
PaddingRight=UDim.new(0,t.Padding+3),
PaddingBottom=UDim.new(0,t.Padding+3),
}),
})
u.Font="Code"

local v=h("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize=o.Height~=nil and"XY"or"X",
ScrollingDirection=o.Height~=nil and"XY"or"X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
u,
})

local w=g.Icon"copy"
local x=o.CanCopied
and h("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,35,0,35),
Position=UDim2.new(1,-t.Padding/2,0,t.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=r and true or false,
},{
g.NewRoundFrame(t.Radius-4,"Squircle",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
h("UIScale",{
Scale=1,
}),
h("ImageLabel",{
Image=w and w[1],
ImageRectSize=w and w[2]and w[2].ImageRectSize,
ImageRectOffset=w and w[2]and w[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.1,
}),
}),
})
or nil

local y,z=g.NewRoundFrame(t.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})

local A,B=g.NewRoundFrame(t.Radius,"Squircle-TL-TR",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(t.Padding*2)),
Visible=o.Title and true or false,
},{










h("TextLabel",{
Text=o.Title,



TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=18,
AutomaticSize="Y",
FontFace=Font.new(g.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,x and-20-(t.Padding*2),0,0),
}),
h("UIPadding",{

PaddingLeft=UDim.new(0,t.Padding+3),
PaddingRight=UDim.new(0,t.Padding+3),

}),
h("UIListLayout",{
Padding=UDim.new(0,t.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

local C,D=g.NewRoundFrame(t.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=o.Height~=nil
and UDim2.new(1,0,o.Height.Scale,o.Height.Offset==0 and-40 or o.Height.Offset)
or UDim2.new(1,0,0,20+(t.Padding*2)),
AutomaticSize=o.Height~=nil and"None"or"Y",
Parent=q,
},{
y,
h("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,o.Height~=nil and 1 or 0,0),
AutomaticSize=o.Height~=nil and"None"or"Y",
},{
A,
v,
h("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
x,
},nil,true)

t.CodeFrame=C
t.CodeFrameModule=D
t.OutlineFrame=y
t.OutlineFrameModule=z
t.TopbarFrame=A
t.TopbarFrameModule=B

g.AddSignal(u:GetPropertyChangedSignal"TextBounds",function()
if o.Height~=nil then
v.Size=UDim2.new(1,0,1,o.Title~=nil and-(20+(t.Padding*2))or nil)
else
v.Size=
UDim2.new(1,0,0,(u.TextBounds.Y/(s or 1))+((t.Padding+3)*2))
end
end)

function t.Set(E)
u.Text=n.run(E,o.CodeTheme)
end

function t.Destroy()
C:Destroy()
t=nil
end

t.Set(o.Code)

if x then
g.AddSignal(x.InputBegan,function(E:InputObject)
if
E.UserInputType==Enum.UserInputType.MouseButton1
or E.UserInputType==Enum.UserInputType.Touch
then
l(x.Button,0.05,{ImageTransparency=0.95}):Play()
l(x.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
g.AddSignal(x.InputEnded,function()
l(x.Button,0.08,{ImageTransparency=1}):Play()
l(x.Button.UIScale,0.08,{Scale=1}):Play()
end)
g.AddSignal(x.MouseButton1Click,function()
if r then
r()
local E=g.Icon"check"
if E then
x.Button.ImageLabel.Image=E[1]
x.Button.ImageLabel.ImageRectSize=E[2].ImageRectSize
x.Button.ImageLabel.ImageRectOffset=E[2].ImageRectPosition
end

g.Delay(1,function()
local F=g.Icon"copy"
if F then
x.Button.ImageLabel.Image=F[1]
x.Button.ImageLabel.ImageRectSize=F[2].ImageRectSize
x.Button.ImageLabel.ImageRectOffset=F[2].ImageRectPosition
end
end)
end
end)
end

return t
end

return b end function a.N()

local b=a.load'e'local g=
b.New


local h=a.load'M'

local l={}

function l.New(n,o)
local p={
__type="Code",
Title=o.Title,
Code=o.Code,
CodeSize=o.CodeSize or 18,
Height=o.Height,
CodeTheme=o.CodeTheme,
Locked=false,
CanCopied=o.CanCopied~=false,
OnCopy=o.OnCopy,

Index=o.Index,
}

local q=not p.Locked











local r=h.New(p,o.Window,o.Parent,function()
if q then
local r=p.Title or"code"
local s,t=pcall(function()
if toclipboard then
toclipboard(p.Code)
end
if setclipboard then
setclipboard(p.Code)
end

if p.OnCopy then
p.OnCopy()
end
end)
if not s then
o.WindUI:Notify{
Title="Error",
Content="The "..r.." is not copied. Error: "..t,
Icon="x",
Duration=5,
}
end
end
end,o.WindUI.UIScale)

function p.SetCode(s,t)
r.Set(t)
p.Code=t
end

function p.Set(s,t)
return p.SetCode(t)
end

function p.Destroy(s)
r.Destroy()
p=nil
end

function p.UpdateShape(s)
if o.Window.NewElements then
local t=b:GetElementPosition(
s.Elements,
p.Index,
o.ParentType=="HStack"or o.ParentType=="Group"
)

if t and r.CodeFrameModule then
r.CodeFrameModule:SetType(t)

print(t)
r.TopbarFrameModule:SetType(
table.find({"Squircle-BL-BR","SquircleH-BL-BR"},t)~=nil and"Square"or t
)
end
end
end

p.UIElements={Main=r.CodeFrame}
p.ElementFrame=r.CodeFrame

return p.__type,p
end

return l end function a.O()

local b=a.load'e'
local g=b.New local h=
b.Tween

local l=(cloneref or clonereference or function(l)
return l
end)

local n=l(game:GetService"UserInputService")
l(game:GetService"TouchInputService")
local o=l(game:GetService"RunService")
local p=l(game:GetService"Players")local q=

o.RenderStepped
local r=p.LocalPlayer
local s=r:GetMouse()

local t=a.load'n'.New
local u=a.load'G'.New

local v={
UICorner=9,

}

local w

function v.Colorpicker(x,y,z,A,B)
local C={
__type="Colorpicker",
Title=y.Title,
Desc=y.Desc,
Default=y.Value or y.Default,
Callback=y.Callback,
Transparency=y.Transparency,
UIElements=y.UIElements,

TextPadding=10,
}

local D={}
local E=C.Transparency~=nil

function C.SetHSVFromRGB(F,G)
local H,I,J=Color3.toHSV(G)
C.Hue=H
C.Sat=I
C.Vib=J
end

C:SetHSVFromRGB(C.Default)

local F=a.load'm'
local G=F.Create(nil,"Dialog",z,A,z.UIElements.Main.Main)

C.ColorpickerFrame=G

G.UIElements.Main.Size=UDim2.new(1,0,0,0)



local H,I,J=C.Hue,C.Sat,C.Vib

C.UIElements.Title=g("TextLabel",{
Text=C.Title,
TextSize=20,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=G.UIElements.Main,
},{
g("UIPadding",{
PaddingTop=UDim.new(0,C.TextPadding/2),
PaddingLeft=UDim.new(0,C.TextPadding/2),
PaddingRight=UDim.new(0,C.TextPadding/2),
PaddingBottom=UDim.new(0,C.TextPadding/2),
}),
})





local K=g("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})

local L=g("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=K,
BackgroundColor3=C.Default,
},{
g("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
g("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

C.UIElements.SatVibMap=g("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+C.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(H,1,1),
BackgroundTransparency=0,
Parent=G.UIElements.Main,
},{
g("UICorner",{
CornerRadius=UDim.new(0,8),
}),
b.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
g("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

L,
})

C.UIElements.Inputs=g("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(
E and 240 or 210,
40+C.TextPadding
),
BackgroundTransparency=1,
Parent=G.UIElements.Main,
},{
g("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
}),
})





local M=g("Frame",{
BackgroundColor3=C.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=C.Transparency,
},{
g("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

g("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+C.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=G.UIElements.Main,
},{
g("UICorner",{
CornerRadius=UDim.new(0,8),
}),
b.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
g("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),







M,
})

local N=g("Frame",{
BackgroundColor3=C.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
g("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

g("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+C.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=G.UIElements.Main,
},{
g("UICorner",{
CornerRadius=UDim.new(0,8),
}),







b.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
g("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
N,
})

local O={}

for P=0,1,0.1 do
table.insert(O,ColorSequenceKeypoint.new(P,Color3.fromHSV(P,1,1)))
end

local P=g("UIGradient",{
Color=ColorSequence.new(O),
Rotation=90,
})

local Q=g("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=K,


BackgroundColor3=C.Default,
},{
g("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
g("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local R=g("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+C.TextPadding),
Parent=G.UIElements.Main,
},{
g("UICorner",{
CornerRadius=UDim.new(1,0),
}),
P,
K,
})

local function CreateNewInput(S,T)
local U=u(S,nil,C.UIElements.Inputs,nil,nil,nil,nil,nil,true)

g("TextLabel",{
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=17,
FontFace=Font.new(b.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=U.Frame,
Text=S,
})

g("UIScale",{
Parent=U,
Scale=0.85,
})

U.Frame.Frame.TextBox.Text=T
U.Size=UDim2.new(0,150,0,42)

return U
end

local function ToRGB(S)
return{
R=math.floor(S.R*255),
G=math.floor(S.G*255),
B=math.floor(S.B*255),
}
end

local S=CreateNewInput("Hex","#"..C.Default:ToHex())

local T=CreateNewInput("Red",ToRGB(C.Default).R)
local U=CreateNewInput("Green",ToRGB(C.Default).G)
local V=CreateNewInput("Blue",ToRGB(C.Default).B)
local W
if E then
W=CreateNewInput("Alpha",((1-C.Transparency)*100).."%")
end

local X=g("Frame",{
Size=UDim2.new(0,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+C.TextPadding),
BackgroundTransparency=1,
Parent=G.UIElements.Main,
LayoutOrder=4,
},{
g("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),






})

b.AddSignal(G.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",function()
C.UIElements.Title.Size=UDim2.new(
0,
G.UIElements.Main.AbsoluteSize.X/y.UIScale-(G.UIPadding*2),
0,
0
)
X.Size=UDim2.new(
0,
G.UIElements.Main.AbsoluteSize.X/y.UIScale-G.UIPadding*2,
0,
40
)
end)

local Y={
{
Title="Cancel",
Variant="Secondary",
Callback=function()
y.IsShowed=false
for Y,Z in next,D do
Z:Disconnect()
end
D={}
end,
},
{
Title="Apply",

Variant="Primary",
Callback=function()
y.IsShowed=false
for Y,Z in next,D do
Z:Disconnect()
end
D={}

B(Color3.fromHSV(C.Hue,C.Sat,C.Vib),C.Transparency)
end,
},
}

for Z,_ in next,Y do
local aa=t(
_.Title,
_.Icon,
_.Callback,
_.Variant,
X,
G,
true
)
aa.Size=UDim2.new(0.5,-3,0,40)
aa.AutomaticSize="None"
end

local aa,Z,_
if E then
local ab=g("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})

Z=g("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=ab,
},{
g("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
g("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

_=g("Frame",{
Size=UDim2.fromScale(1,1),
},{
g("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
g("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})

aa=g("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+C.TextPadding),
Parent=G.UIElements.Main,
BackgroundTransparency=1,
},{
g("UICorner",{
CornerRadius=UDim.new(1,0),
}),
g("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
g("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
_,
ab,
})
end

function C.Round(ab,ac,ad)
if ad==0 then
return math.floor(ac)
end
ac=tostring(ac)
return ac:find"%."and tonumber(ac:sub(1,ac:find"%."+ad))or ac
end

function C.Update(ab,ac,ad)
if ac then
H,I,J=Color3.toHSV(ac)
else
H,I,J=C.Hue,C.Sat,C.Vib
end

C.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(H,1,1)
L.Position=UDim2.new(I,0,1-J,0)
L.BackgroundColor3=Color3.fromHSV(H,I,J)
N.BackgroundColor3=Color3.fromHSV(H,I,J)
Q.BackgroundColor3=Color3.fromHSV(H,1,1)
Q.Position=UDim2.new(0.5,0,H,0)

S.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(H,I,J):ToHex()
T.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(H,I,J)).R
U.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(H,I,J)).G
V.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(H,I,J)).B

if ad or E then
N.BackgroundTransparency=C.Transparency or ad
_.BackgroundColor3=Color3.fromHSV(H,I,J)
Z.BackgroundColor3=Color3.fromHSV(H,I,J)
Z.BackgroundTransparency=C.Transparency or ad
Z.Position=UDim2.new(0.5,0,1-C.Transparency or ad,0)
W.Frame.Frame.TextBox.Text=C:Round(
(1-C.Transparency or ad)*100,
0
).."%"
end
end

C:Update(C.Default,C.Transparency)

local function GetRGB()
local ab=Color3.fromHSV(C.Hue,C.Sat,C.Vib)
return{R=math.floor(ab.r*255),G=math.floor(ab.g*255),B=math.floor(ab.b*255)}
end



local function clamp(ab,ac,ad)
return math.clamp(tonumber(ab)or 0,ac,ad)
end

table.insert(
D,
b.AddSignal(S.Frame.Frame.TextBox.FocusLost,function(ab)
if ab then
local ac=S.Frame.Frame.TextBox.Text:gsub("#","")
local ad,ae=false
if#ac==6 and ac:match'^%x+$'then ad,ae=pcall(Color3.fromHex,ac)end
if ad and typeof(ae)=="Color3"then
C.Hue,C.Sat,C.Vib=Color3.toHSV(ae)
C:Update()
C.Default=ae
else
S.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(C.Hue,C.Sat,C.Vib):ToHex()
end
end
end)
)

local function updateColorFromInput(ab,ac)
b.AddSignal(ab.Frame.Frame.TextBox.FocusLost,function(ad)
if ad then
local ae=ab.Frame.Frame.TextBox
local af=GetRGB()
local ag=clamp(ae.Text,0,255)
ae.Text=tostring(ag)

af[ac]=ag
local ah=Color3.fromRGB(af.R,af.G,af.B)
C.Hue,C.Sat,C.Vib=Color3.toHSV(ah)
C:Update()
end
end)
end

updateColorFromInput(T,"R")
updateColorFromInput(U,"G")
updateColorFromInput(V,"B")

if E then
b.AddSignal(W.Frame.Frame.TextBox.FocusLost,function(ab)
if ab then
local ac=W.Frame.Frame.TextBox
local ad=clamp(ac.Text,0,100)
ac.Text=tostring(ad)

C.Transparency=1-ad*0.01
C:Update(nil,C.Transparency)
end
end)
end



local function UpdateSatVib(ab,ac)
local ad=ab.AbsolutePosition.X
local ae=ad+ab.AbsoluteSize.X
local af=ab.AbsolutePosition.Y
local ag=af+ab.AbsoluteSize.Y

local ah=math.clamp(s.X,ad,ae)
local ai=math.clamp(s.Y,af,ag)

ac.Sat=(ah-ad)/(ae-ad)
ac.Vib=1-((ai-af)/(ag-af))

ac:Update()
end

local function UpdateHue(ab,ac)
local ad=ab.AbsolutePosition.Y
local ae=ad+ab.AbsoluteSize.Y

local af=math.clamp(s.Y,ad,ae)

ac.Hue=(af-ad)/(ae-ad)

ac:Update()
end

local function UpdateTransparency(ab,ac)
local ad=ab.AbsolutePosition.Y
local ae=ad+ab.AbsoluteSize.Y

local af=math.clamp(s.Y,ad,ae)

ac.Transparency=1-((af-ad)/(ae-ad))

ac:Update()
end

local ab=A.GenerateGUID()

table.insert(
D,
b.AddSignal(n.InputChanged,function(ac)
if
ac.UserInputType~=Enum.UserInputType.MouseMovement
and ac.UserInputType~=Enum.UserInputType.Touch
then
return
end

if w=="SatVib"then
UpdateSatVib(C.UIElements.SatVibMap,C)
elseif w=="Hue"then
UpdateHue(R,C)
elseif w=="Transparency"then
UpdateTransparency(aa,C)
end
end)
)

table.insert(
D,
b.AddSignal(C.UIElements.SatVibMap.InputBegan,function(ac)
if
ac.UserInputType~=Enum.UserInputType.MouseButton1
and ac.UserInputType~=Enum.UserInputType.Touch
then
return
end

if A.CurrentInput and A.CurrentInput~=ab then
return
end
A.CurrentInput=ab

if w and w~="SatVib"then
return
end

w="SatVib"

UpdateSatVib(C.UIElements.SatVibMap,C)
end)
)

table.insert(
D,
b.AddSignal(R.InputBegan,function(ac)
if
ac.UserInputType~=Enum.UserInputType.MouseButton1
and ac.UserInputType~=Enum.UserInputType.Touch
then
return
end

if A.CurrentInput and A.CurrentInput~=ab then
return
end
A.CurrentInput=ab

if w and w~="Hue"then
return
end

w="Hue"

UpdateHue(R,C)
end)
)

if aa then
table.insert(
D,
b.AddSignal(aa.InputBegan,function(ac)
if
ac.UserInputType~=Enum.UserInputType.MouseButton1
and ac.UserInputType~=Enum.UserInputType.Touch
then
return
end

if A.CurrentInput and A.CurrentInput~=ab then
return
end
A.CurrentInput=ab

if w and w~="Transparency"then
return
end

w="Transparency"

UpdateTransparency(aa,C)
end)
)
end

table.insert(
D,
b.AddSignal(n.InputEnded,function(ac)
w=nil

if A.CurrentInput and A.CurrentInput~=ab then
return
end
A.CurrentInput=nil
end)
)

return C
end

function v.New(aa,ab)
local ac={
__type="Colorpicker",
Title=ab.Title or"Colorpicker",
Desc=ab.Desc or nil,
Locked=ab.Locked or false,
LockedTitle=ab.LockedTitle,
Default=ab.Default or Color3.new(1,1,1),
Callback=ab.Callback or function()end,

UIScale=ab.UIScale,
Transparency=ab.Transparency,
UIElements={},

IsShowed=false,
}

local ad=true



ac.ColorpickerFrame=a.load'x'{
Title=ac.Title,
Desc=ac.Desc,
Parent=ab.Parent,
TextOffset=40,
Hover=false,
Tab=ab.Tab,
Index=ab.Index,
Window=ab.Window,
ElementTable=ac,
ParentConfig=ab,
Tags=ab.Tags,
}

ac.UIElements.Colorpicker=b.NewRoundFrame(v.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=ac.Default,
Parent=ac.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,26,0,26),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2,
},{
b.NewRoundFrame(v.UICorner,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=0.55,
}),
},true)

function ac.Lock(ae)
ac.Locked=true
ad=false
return ac.ColorpickerFrame:Lock(ac.LockedTitle)
end
function ac.Unlock(ae)
ac.Locked=false
ad=true
return ac.ColorpickerFrame:Unlock()
end

if ac.Locked then
ac:Lock()
end

function ac.Update(ae,af,ag)
ac.UIElements.Colorpicker.ImageTransparency=ag or 0
ac.UIElements.Colorpicker.ImageColor3=af
ac.Default=af
if ag then
ac.Transparency=ag
end
end

function ac.Set(ae,af,ag)
return ac:Update(af,ag)
end

b.AddSignal(ac.UIElements.Colorpicker.MouseButton1Click,function()
if ad and not ac.IsShowed then
ac.IsShowed=true

v:Colorpicker(ac,ab.Window,ab.WindUI,function(ae,af)
ac:Update(ae,af)
ac.Default=ae
ac.Transparency=af
b.SafeCallback(ac.Callback,ae,af)
end).ColorpickerFrame
:Open()
end
end)

return ac.__type,ac
end

return v end function a.P()

local aa=a.load'e'
local ab=aa.New
local ac=aa.Tween

local ad={}

function ad.New(ae,af)
local ag={
__type="Section",
Title=af.Title or"Section",
Desc=af.Desc,
Icon=af.Icon,
IconThemed=af.IconThemed,
TextXAlignment=af.TextXAlignment or"Left",
TextSize=af.TextSize or 16,
DescTextSize=af.DescTextSize or 13,
Box=af.Box or false,
BoxBorder=af.BoxBorder or false,
FontWeight=af.FontWeight or Enum.FontWeight.SemiBold,
DescFontWeight=af.DescFontWeight or Enum.FontWeight.Medium,
TextTransparency=af.TextTransparency or 0.05,
DescTextTransparency=af.DescTextTransparency or 0.4,
Opened=af.Opened or false,
UIElements={},

HeaderSize=48,
IconSize=20,
Padding=10,

Elements={},

Expandable=false,
}

local ah

function ag.SetIcon(ai,b)
ag.Icon=b or nil
if ah then
ah:Destroy()
end
if b then
ah=aa.Image(
b,
b..":"..ag.Title,
0,
af.Window.Folder,
ag.__type,
true,
ag.IconThemed,
"SectionIcon"
)
ah.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
end
end

local ai=aa.Icon"chevron-down"
local b=ab("Frame",{
Size=UDim2.new(0,ag.IconSize,0,ag.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
ab("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=ai and ai[1],
ImageRectSize=ai and ai[2]and ai[2].ImageRectSize,
ImageRectOffset=ai and ai[2]and ai[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})

if ag.Icon then
ag:SetIcon(ag.Icon)
end

local g=ab("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment=ag.TextXAlignment,
VerticalAlignment="Center",
Padding=UDim.new(0,4),
}),
})

local l,n

local function createTitle(o,p)
return ab("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=ag.TextXAlignment,
AutomaticSize="Y",
TextSize=p=="Title"and ag.TextSize or ag.DescTextSize,
TextTransparency=p=="Title"and ag.TextTransparency or ag.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,p=="Title"and ag.FontWeight or ag.DescFontWeight),


Text=o,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=g,
})
end

l=createTitle(ag.Title,"Title")
if ag.Desc then
n=createTitle(ag.Desc,"Desc")
end

local function UpdateTitleSize()
local o=0
if ah then
o=o-(ag.IconSize+8)
end
if b.Visible then
o=o-(ag.IconSize+8)
end
g.Size=UDim2.new(1,o,0,0)
end

local o=aa.NewRoundFrame(af.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=af.Parent,

AutomaticSize="Y",
ThemeTag={
ImageTransparency=ag.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not ag.Box and 1 or nil,
},{
aa.NewRoundFrame(af.Window.ElementConfig.UICorner-1,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ThemeTag={

ImageColor3="SectionBoxBorder",
},
ImageTransparency=ag.Box and ag.BoxBorder and 0.92 or 1,
Name="Outline",
ClipsDescendants=true,
},{
ab("TextButton",{
Size=UDim2.new(1,0,0,ag.Expandable and 0 or(not n and ag.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not ag.Expandable or n)and"Y"or nil,
Text="",
Name="Top",
},{
ag.Box and ab("UIPadding",{
PaddingTop=UDim.new(
0,
af.Window.ElementConfig.UIPadding+(af.Window.NewElements and 4 or 0)
),
PaddingLeft=UDim.new(
0,
af.Window.ElementConfig.UIPadding+(af.Window.NewElements and 4 or 0)
),
PaddingRight=UDim.new(
0,
af.Window.ElementConfig.UIPadding+(af.Window.NewElements and 4 or 0)
),
PaddingBottom=UDim.new(
0,
af.Window.ElementConfig.UIPadding+(af.Window.NewElements and 4 or 0)
),
})or nil,
ah,
g,
ab("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
b,
}),
ab("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,ag.HeaderSize+10),
},{
ag.Box and ab("UIPadding",{
PaddingLeft=UDim.new(0,af.Window.ElementConfig.UIPadding/1.5),
PaddingRight=UDim.new(0,af.Window.ElementConfig.UIPadding/1.5),
PaddingBottom=UDim.new(0,af.Window.ElementConfig.UIPadding/1.5),
})or nil,
ab("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,af.Tab.Gap),
VerticalAlignment="Top",
}),
}),
}),
})





ag.ElementFrame=o

aa.AddSignal(o.Outline.Top:GetPropertyChangedSignal"AbsoluteSize",function()
o.Outline.Content.Position=UDim2.new(0,0,0,(o.Outline.Top.AbsoluteSize.Y/af.UIScale)+10)

if ag.Opened then
ag:Open(true)
else
ag.Close(true)
end
end)

local p=af.ElementsModule

p.Load(ag,o.Outline.Content,p.Elements,af.Window,af.WindUI,function()
if not ag.Expandable then
ag.Expandable=true
b.Visible=true
UpdateTitleSize()
end
end,p,af.UIScale,af.Tab)

UpdateTitleSize()

function ag.SetTitle(q,r)
ag.Title=r
l.Text=r
end

function ag.SetDesc(q,r)
ag.Desc=r
if not n then
n=createTitle(r,"Desc")
end
n.Text=r
end

function ag.Destroy(q)
for r,s in next,ag.Elements do
s:Destroy()
end








o:Destroy()
end

function ag.Open(q,r)
if ag.Expandable then
ag.Opened=true
if r then
o.Size=UDim2.new(
o.Size.X.Scale,
o.Size.X.Offset,
0,
o.Outline.Top.AbsoluteSize.Y/af.UIScale
+(o.Outline.Content.AbsoluteSize.Y/af.UIScale)
+10
)
b.ImageLabel.Rotation=180
else
ac(o,0.33,{
Size=UDim2.new(
o.Size.X.Scale,
o.Size.X.Offset,
0,
o.Outline.Top.AbsoluteSize.Y/af.UIScale
+(o.Outline.Content.AbsoluteSize.Y/af.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ac(
b.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function ag.Close(q,r)
if ag.Expandable then
ag.Opened=false
if r then
o.Size=UDim2.new(
o.Size.X.Scale,
o.Size.X.Offset,
0,
(o.Outline.Top.AbsoluteSize.Y/af.UIScale)
)
b.ImageLabel.Rotation=0
else
ac(o,0.26,{
Size=UDim2.new(
o.Size.X.Scale,
o.Size.X.Offset,
0,
(o.Outline.Top.AbsoluteSize.Y/af.UIScale)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ac(
b.ImageLabel,
0.2,
{Rotation=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end

aa.AddSignal(o.Outline.Top.MouseButton1Click,function()
if ag.Expandable then
if ag.Opened then
ag:Close()
else
ag:Open()
end
end
end)

aa.AddSignal(o.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ag.Opened then
ag:Open(true)
else
ag:Close(true)
end
end)

aa.Spawn(function()
if ag.Expandable then








o.Size=
UDim2.new(o.Size.X.Scale,o.Size.X.Offset,0,o.Outline.Top.AbsoluteSize.Y/af.UIScale)
o.AutomaticSize="None"
o.Outline.Top.Size=UDim2.new(1,0,0,(not n and ag.HeaderSize or 0))
o.Outline.Top.AutomaticSize=(not ag.Expandable or n)and"Y"or"None"
o.Outline.Content.Visible=true
end
if ag.Opened then
ag:Open()
else
ag:Close(true)
end
end)

return ag.__type,ag
end

return ad end function a.Q()

local aa=a.load'e'
local ab=aa.New

local ac={}

function ac.New(ad,ae)
local af=ab("Frame",{
Parent=ae.Parent,
Size=not table.find({"Group","HStack"},ae.ParentType)and UDim2.new(1,-7,0,7*(ae.Columns or 1))or UDim2.new(0,7*(ae.Columns or 1),0,0),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=af}
end

return ac end function a.R()
local aa=a.load'e'
local ab=aa.New

local ac={}

local function ParseAspectRatio(ad)
if type(ad)=="string"then
local ae,af=ad:match"(%d+):(%d+)"
if ae and af then
return tonumber(ae)/tonumber(af)
end
elseif type(ad)=="number"then
return ad
end
return nil
end

function ac.New(ad,ae)
local af={
__type="Image",
Image=ae.Image or"",
AspectRatio=ae.AspectRatio or"16:9",
Radius=ae.Radius or ae.Window.ElementConfig.UICorner,
}
local ag=aa.Image(
af.Image,
af.Image,
af.Radius,
ae.Window.Folder,
"Image",
false
)
if ag and ag.Parent then
ag.Parent=ae.Parent
ag.Size=UDim2.new(1,0,0,0)
ag.BackgroundTransparency=1












local ah=ParseAspectRatio(af.AspectRatio)
local ai

if ah then
ai=ab("UIAspectRatioConstraint",{
Parent=ag,
AspectRatio=ah,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end

function af.Destroy(b)
ag:Destroy()
end
end

return af.__type,af
end

return ac end function a.S()
local aa=a.load'e'
local ab=aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="Group",
Elements={},
ElementFrame=nil,
}

local ag=ab("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ae.Parent,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,ae.Tab and ae.Tab.Gap or(ae.Window.NewElements and 1 or 6))
}),
})

af.ElementFrame=ag

local ah=ae.ElementsModule
ah.Load(
af,
ag,
ah.Elements,
ae.Window,
ae.WindUI,
function(ai,b)
local g=ae.Tab and ae.Tab.Gap or(ae.Window.NewElements and 1 or 6)

local l={}
local n=0

for o,p in next,b do
if p.__type=="Space"then
n=n+(p.ElementFrame.Size.X.Offset or 6)
elseif p.__type=="Divider"then
n=n+(p.ElementFrame.Size.X.Offset or 1)
else
table.insert(l,p)
end
end

local o=#l
if o==0 then return end

local p=1/o

local q=g*(o-1)

local r=-(q+n)

local s=math.floor(r/o)
local t=r-(s*o)

for u,v in next,l do
local w=s
if u<=math.abs(t)then
w=w-1
end

if v.ElementFrame then
v.ElementFrame.Size=UDim2.new(p,w,1,0)
end
end
end,
ah,
ae.UIScale,
ae.Tab
)



return af.__type,af
end

return ac end function a.T()
local aa=a.load'e'
local ab=aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="HStack",
AutoSpace=ae.AutoSpace or false,
Elements={},
ElementFrame=nil,
}

local ag=ab("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ae.Parent,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,ae.Tab and ae.Tab.Gap or(ae.Window.NewElements and 1 or 6)),
}),
})

af.ElementFrame=ag

local ah=ae.ElementsModule
ah.Load(
af,
ag,
ah.Elements,
ae.Window,
ae.WindUI,
function(ai,b)
local g=ae.Tab and ae.Tab.Gap or(ae.Window.NewElements and 1 or 6)

local l={}
local n=0

for o,p in next,b do
if p.__type=="Space"then
n=n+(p.ElementFrame.Size.X.Offset or 6)
elseif p.__type=="Divider"then
n=n+(p.ElementFrame.Size.X.Offset or 1)
else
table.insert(l,p)
end
end

local o=#l
if o==0 then
return
end

local p=1/o

local q=g*(o-1)

local r=-(q+n)

local s=math.floor(r/o)
local t=r-(s*o)

for u,v in next,l do
local w=s
if u<=math.abs(t)then
w=w-1
end

if v.ElementFrame then
v.ElementFrame.Size=UDim2.new(p,w,1,0)
end
end
end,
ah,
ae.UIScale,
ae.Tab
)

if af.AutoSpace then
for ai in next,ah.Elements do
if ai~="Space"and ai~="Divider"then
local b=af[ai]
af[ai]=function(g,l)
if#af.Elements>0 then
af:Space()
end
return b(g,l)
end
end
end
end

return af.__type,af
end

return ac end function a.U()

local aa=a.load'e'
local ab=aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="VStack",
Elements={},
ElementFrame=nil,
}

local ag=ab("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ae.Parent,
},{
ab("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",

Padding=UDim.new(0,ae.Tab and ae.Tab.Gap or(ae.Window.NewElements and 1 or 6))
}),
})

af.ElementFrame=ag

local ah=ae.ElementsModule
ah.Load(
af,
ag,
ah.Elements,
ae.Window,
ae.WindUI,







































nil,
ah,
ae.UIScale,
ae.Tab
)



return af.__type,af
end

return ac end function a.V()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"UserInputService")

local ac=a.load'e'
local ad=ac.New

local ae={}














function ae.New(af,ag:ConfigType__DARKLUA_TYPE_a)
local ah={
__type="Viewport",
Object=ag.Object,
Camera=ag.Camera or Instance.new"Camera",
Interactive=ag.Interactive or false,
Height=ag.Height or 200,
Focused=ag.Focused~=false,
}

local ai=false
local b=false
local g,l=0

local n=ac.NewRoundFrame(ag.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,ah.Height),
Parent=ag.Parent,
ThemeTag={
ImageColor3="ViewportBackground",
ImageTransparency="ViewportBackgroundTransparency",
},
},{
ad("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ad("UICorner",{
CornerRadius=UDim.new(0,ag.Window.ElementConfig.UICorner),
}),
ad("ViewportFrame",{
Name="Viewport",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
CurrentCamera=ah.Camera,
Active=ah.Interactive,
},{
ah.Object,
}),
}),
})

local function IsTouchInsideViewport(o)
local p=n.CanvasGroup.Viewport.AbsolutePosition
local q=n.CanvasGroup.Viewport.AbsoluteSize

return o.X>=p.X
and o.X<=p.X+q.X
and o.Y>=p.Y
and o.Y<=p.Y+q.Y
end

local o=ag.WindUI.GenerateGUID()

ac.AddSignal(n.CanvasGroup.Viewport.MouseEnter,function()
if ah.Interactive then
ag.Tab.UIElements.ContainerFrame.ScrollingEnabled=false
end
end)

ac.AddSignal(n.CanvasGroup.Viewport.InputEnded,function(p)
if
p.UserInputType==Enum.UserInputType.MouseMovement
or p.UserInputType==Enum.UserInputType.Touch
then
ag.Tab.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)

ac.AddSignal(n.CanvasGroup.Viewport.InputBegan,function(p)
if ah.Interactive then
if
(p.UserInputType==Enum.UserInputType.MouseButton1)
or(p.UserInputType==Enum.UserInputType.Touch and not b)
then
if ag.WindUI.CurrentInput and ag.WindUI.CurrentInput~=o then
return
end

ag.WindUI.CurrentInput=o

ai=true
l=p.Position
end
end
end)

ac.AddSignal(ab.InputEnded,function(p)
if ah.Interactive then
if
p.UserInputType==Enum.UserInputType.MouseButton1
or p.UserInputType==Enum.UserInputType.Touch
then
if ag.WindUI.CurrentInput and ag.WindUI.CurrentInput~=o then
return
end

ag.WindUI.CurrentInput=nil

ai=false
end
end
end)

ac.AddSignal(ab.InputChanged,function(p)
if ah.Interactive and ai and not b then
if
p.UserInputType==Enum.UserInputType.MouseMovement
or p.UserInputType==Enum.UserInputType.Touch
then
local q=p.Position-l
l=p.Position

local r=ah.Object:GetPivot().Position
local s=ah.Camera

local t=CFrame.fromAxisAngle(Vector3.new(0,1,0),-q.X*0.02)
s.CFrame=CFrame.new(r)*t*CFrame.new(-r)*s.CFrame

local u=CFrame.fromAxisAngle(s.CFrame.RightVector,-q.Y*0.02)
local v=CFrame.new(r)*u*CFrame.new(-r)*s.CFrame

if v.UpVector.Y>0.1 then
s.CFrame=v
end
end
end
end)

ac.AddSignal(n.CanvasGroup.Viewport.InputChanged,function(p)
if ah.Interactive then
if p.UserInputType==Enum.UserInputType.MouseWheel then
local q=p.Position.Z*2
ah.Camera.CFrame+=ah.Camera.CFrame.LookVector*q
end
end
end)

ac.AddSignal(ab.TouchPinch,function(p,q,r,s)
if not IsTouchInsideViewport(p[1])or not IsTouchInsideViewport(p[2])then
return
end
if ah.Interactive then
if s==Enum.UserInputState.Begin then
b=true
ai=false
g=(p[1]-p[2]).Magnitude
elseif s==Enum.UserInputState.Change then
if b then
local t=(p[1]-p[2]).Magnitude
local u=(t-g)*0.03
g=t
ah.Camera.CFrame+=ah.Camera.CFrame.LookVector*u
end
elseif s==Enum.UserInputState.End or s==Enum.UserInputState.Cancel then
b=false
end
end
end)

local function FocusCamera()
local p=ah.Object:IsA"BasePart"and ah.Object.Size
or select(2,ah.Object:GetBoundingBox(0))
local q=math.max(p.X,p.Y,p.Z)
local r=q*2
local s=ah.Object:GetPivot().Position

ah.Camera.CFrame=
CFrame.new(s+Vector3.new(0,q/2,r),s)
end

if ah.Focused then
FocusCamera()
end

function ah.SetObject(p,q,r)
if r then
q=q:Clone()
end
if ah.Object then
ah.Object:Destroy()
end

ah.Object=q
ah.Object.Parent=n.CanvasGroup.Viewport
end

function ah.SetHeight(p,q)
n.Size=UDim2.new(1,0,0,q)
end

function ah.Focus(p)
if ah.Object then
FocusCamera()
end
end

function ah.SetCamera(p,q)
ah.Camera=q
n.CanvasGroup.Viewport.CurrentCamera=q
end

function ah.SetInteractive(p,q)
ah.Interactive=q
n.CanvasGroup.Viewport.Active=q
end

ah.Main=n

return ah.__type,ah
end

return ae end function a.W()

return{
Elements={
Paragraph=function()return a.load'y'end,
Button=function()return a.load'z'end,
Toggle=function()return a.load'C'end,
Slider=function()return a.load'D'end,
ProgressBar=function()return a.load'E'end,
Keybind=function()return a.load'F'end,
Input=function()return a.load'H'end,
Dropdown=function()return a.load'K'end,
Code=function()return a.load'N'end,
Colorpicker=function()return a.load'O'end,
Section=function()return a.load'P'end,
Divider=function()return a.load'I'end,
Space=function()return a.load'Q'end,
Image=function()return a.load'R'end,
Group=function()return a.load'S'end,
HStack=function()return a.load'T'end,
VStack=function()return a.load'U'end,
Viewport=function()return a.load'V'end,

},
Load=function(aa,ab,ac,ad,ae,af,ag,ah,ai)
for b,g in next,ac do
aa[b]=function(l,n)
n=n or{}
n.Tab=ai or aa
n.ParentType=aa.__type
n.ParentTable=aa
n.Index=#aa.Elements+1
n.GlobalIndex=#ad.AllElements+1
n.Parent=ab
n.Window=ad
n.WindUI=ae
n.UIScale=ah
n.ElementsModule=ag

local o=type(g)=="function"and g()or g local
p, q=o:New(n)

if n.Flag and typeof(n.Flag)=="string"then
if ad.CurrentConfig then
ad.CurrentConfig:Register(n.Flag,q)

if ad.PendingConfigData and ad.PendingConfigData[n.Flag]then
local r=ad.PendingConfigData[n.Flag]

local s=ad.ConfigManager
if s.Parser[r.__type]then
task.defer(function()
local t,u=pcall(function()
s.Parser[r.__type].Load(q,r)
end)

if t then
ad.PendingConfigData[n.Flag]=nil
else
warn(
"[ WindUI ] Failed to apply pending config for '"
..n.Flag
.."': "
..tostring(u)
)
end
end)
end
end
else
ad.PendingFlags=ad.PendingFlags or{}
ad.PendingFlags[n.Flag]=q
end
end

local r
for s,t in next,q do
if typeof(t)=="table"and s~="ElementFrame"and s:match"Frame$"then
r=t
break
end
end

if r then
q.ElementFrame=r.UIElements.Main
function q.SetTitle(s,t)
return r.SetTitle and r:SetTitle(t)
end
function q.SetDesc(s,t)
return r.SetDesc and r:SetDesc(t)
end
function q.SetImage(s,t,u)
return r.SetImage and r:SetImage(t,u)
end
function q.SetThumbnail(s,t,u)
return r.SetThumbnail and r:SetThumbnail(t,u)
end
function q.Highlight(s)
r:Highlight()
end
function q.Destroy(s)
r:Destroy()

table.remove(ad.AllElements,n.GlobalIndex)
table.remove(aa.Elements,n.Index)
table.remove(ai.Elements,n.Index)
aa:UpdateAllElementShapes(aa)
end
end

ad.AllElements[n.Index]=q
aa.Elements[n.Index]=q
if ai then
ai.Elements[n.Index]=q
end

if ad.NewElements then
aa:UpdateAllElementShapes(aa)
end

if af then
af(q,aa.Elements)
end
return q
end
end
function aa.UpdateAllElementShapes(b,g)
for l,n in next,g.Elements do
local o
for p,q in pairs(n)do
if typeof(q)=="table"and p:match"Frame$"then
o=q
break
end
end

if not o and n.UpdateShape then
o=n
end

if o then

o.Index=l
if o.UpdateShape then

o.UpdateShape(g)
end
end
end
end
end,
}end function a.X()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=game:GetService"Players"

aa(game:GetService"UserInputService")
local ac=ab.LocalPlayer:GetMouse()

local ad=a.load'e'
local ae=ad.New

local af=a.load'w'.New
local ag=a.load's'.New



local ah={


Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(ah)end,
}

function ah.Init(ai,b,g,l)
Window=ai
table.clear(ah.Tabs);table.clear(ah.Containers);ah.TabCount=0;ah.SelectedTab=nil
WindUI=b
ah.ToolTipParent=g
ah.TabHighlight=l
return ah
end

function ah.New(ai,b)
local g={
__type="Tab",
Title=ai.Title or"Tab",
Desc=ai.Desc,
Icon=ai.Icon,
IconColor=ai.IconColor,
IconShape=ai.IconShape,
IconThemed=ai.IconThemed,
Locked=ai.Locked,
ShowTabTitle=ai.ShowTabTitle,
TabTitleAlign=ai.TabTitleAlign or"Left",
CustomEmptyPage=(ai.CustomEmptyPage and next(ai.CustomEmptyPage)~=nil)and ai.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=ai.Border,
Selected=false,
Index=nil,
Parent=ai.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=7,

TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}









if g.IconShape then
g.TabPaddingX=2+(Window.UIPadding/4)
g.TabPaddingY=2+(Window.UIPadding/4)
g.TitlePaddingY=2+(Window.UIPadding/4)
end

ah.TabCount=ah.TabCount+1

local l=ah.TabCount
g.Index=l

g.UIElements.Main=ad.NewRoundFrame(g.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=ai.Parent,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ad.NewRoundFrame(g.UICorner-1,"Glass-1.4",{
Size=UDim2.new(1,1,1,1),
ThemeTag={
ImageColor3="TabBorder",
},
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=1,
Name="Outline",
},{













}),
ad.NewRoundFrame(g.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
ae("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ae("TextLabel",{
Text=g.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not g.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ad.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
ae("UIPadding",{
PaddingTop=UDim.new(0,g.TitlePaddingY),


PaddingBottom=UDim.new(0,g.TitlePaddingY),
}),
}),
ae("UIPadding",{
PaddingTop=UDim.new(0,g.TabPaddingY),
PaddingLeft=UDim.new(0,g.TabPaddingX),
PaddingRight=UDim.new(0,g.TabPaddingX),
PaddingBottom=UDim.new(0,g.TabPaddingY),
}),
}),
},true)

g.UIElements.SelectionRail=ae('Frame',{Name='SelectionRail',Parent=g.UIElements.Main,
Size=UDim2.fromOffset(3,6),Position=UDim2.fromScale(0,0.5),AnchorPoint=Vector2.new(0,0.5),
BackgroundTransparency=1,ThemeTag={BackgroundColor3='Primary'}},
{ae('UICorner',{CornerRadius=UDim.new(1,0)})})

local n=0
local o
local p

if g.Icon then
o=ad.Image(
g.Icon,
g.Icon..":"..g.Title,
0,
Window.Folder,
g.__type,
g.IconColor and false or true,
g.IconThemed,
"TabIcon"
)
o.Size=UDim2.new(0,16,0,16)
if g.IconColor then
o.ImageLabel.ImageColor3=g.IconColor
end
if not g.IconShape then
o.Parent=g.UIElements.Main.Frame
g.UIElements.Icon=o
o.ImageLabel.ImageTransparency=not g.Locked and 0 or 0.7
n=-18-(Window.UIPadding/2)
g.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,n,0,0)
elseif g.IconColor then
ad.NewRoundFrame(
g.IconShape~="Circle"and(g.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=g.IconColor,
Parent=g.UIElements.Main.Frame,
},
{
o,
ad.NewRoundFrame(
g.IconShape~="Circle"and(g.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
},
{













}
),
}
)
o.AnchorPoint=Vector2.new(0.5,0.5)
o.Position=UDim2.new(0.5,0,0.5,0)
o.ImageLabel.ImageTransparency=0
o.ImageLabel.ImageColor3=ad.GetTextColorForHSB(g.IconColor,0.68)
n=-28-(Window.UIPadding/2)
g.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,n,0,0)
end

p=
ad.Image(g.Icon,g.Icon..":"..g.Title,0,Window.Folder,g.__type,true,g.IconThemed)
p.Size=UDim2.new(0,16,0,16)
p.ImageLabel.ImageTransparency=not g.Locked and 0 or 0.7
n=-30




end

g.UIElements.ContainerFrame=ae("ScrollingFrame",{
Size=UDim2.new(1,0,1,g.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",

ScrollingDirection="Y",
},{
ae("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
ae("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,g.Gap),
HorizontalAlignment="Center",
}),
})





g.UIElements.ContainerFrameCanvas=ae("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
g.UIElements.ContainerFrame,
ae("Frame",{
Size=UDim2.new(1,-14,1,-14),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Name="ScrollSliderHolder",
}),
ae("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=g.ShowTabTitle or false,
Name="TabTitle",
},{
p,
ae("TextLabel",{
Text=g.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ad.Font,Enum.FontWeight.SemiBold),

RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
ae("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
ae("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=g.TabTitleAlign,
}),
}),
ae("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=g.ShowTabTitle or false,
}),
})

ah.Containers[l]=g.UIElements.ContainerFrameCanvas
ah.Tabs[l]=g

g.ContainerFrame=g.UIElements.ContainerFrameCanvas

ad.AddSignal(g.UIElements.Main.MouseButton1Click,function()
if not g.Locked then
ah:SelectTab(l)
end
end)

if Window.ScrollBarEnabled then
ag(
g.UIElements.ContainerFrame,
g.UIElements.ContainerFrameCanvas.ScrollSliderHolder,
Window,
4,
WindUI
)
end

local q
local r
local s
local t=false


if g.Desc then
ad.AddSignal(g.UIElements.Main.InputBegan,function()
t=true
r=ad.Spawn(function()
task.wait(0.35)
if t and not q then
q=af(g.Desc,ah.ToolTipParent,true)
q.Container.AnchorPoint=Vector2.new(0.5,0.5)

local function updatePosition()
if q then
q.Container.Position=UDim2.new(0,ac.X,0,ac.Y-4)
end
end

updatePosition()
s=ac.Move:Connect(updatePosition)
q:Open()
end
end)
end)
end

ad.AddSignal(g.UIElements.Main.MouseEnter,function()
if not g.Locked then
ad.SetThemeTag(g.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
end
end)
ad.AddSignal(g.UIElements.Main.InputEnded,function()
if g.Desc then
t=false
if r then
task.cancel(r)
r=nil
end
if s then
s:Disconnect()
s=nil
end
if q then
q:Close()
q=nil
end
end

if not g.Locked then
ad.SetThemeTag(g.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end
end)

function g.ScrollToTheElement(u,v)
g.UIElements.ContainerFrame.ScrollingEnabled=false

ad.Tween(g.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
g.Elements[v].ElementFrame.AbsolutePosition.Y
-g.UIElements.ContainerFrame.AbsolutePosition.Y
-g.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ad.Spawn(function()
task.wait(0.48)

if g.Elements[v].Highlight then
g.Elements[v]:Highlight()
end
g.UIElements.ContainerFrame.ScrollingEnabled=true
end)

return g
end



local u=a.load'W'

u.Load(
g,
g.UIElements.ContainerFrame,
u.Elements,
Window,
WindUI,
nil,
u,
b,
g
)

function g.LockAll(v)

for w,x in next,Window.AllElements do
if x.Tab and x.Tab.Index and x.Tab.Index==g.Index and x.Lock then
x:Lock()
end
end
end
function g.UnlockAll(v)
for w,x in next,Window.AllElements do
if x.Tab and x.Tab.Index and x.Tab.Index==g.Index and x.Unlock then
x:Unlock()
end
end
end
function g.GetLocked(v)
local w={}

for x,y in next,Window.AllElements do
if y.Tab and y.Tab.Index and y.Tab.Index==g.Index and y.Locked==true then
table.insert(w,y)
end
end

return w
end
function g.GetUnlocked(v)
local w={}

for x,y in next,Window.AllElements do
if y.Tab and y.Tab.Index and y.Tab.Index==g.Index and y.Locked==false then
table.insert(w,y)
end
end

return w
end

function g.Select(v)
return ah:SelectTab(g.Index)
end

ad.Spawn(function()
if#g.Elements>0 then return end
local v
if g.CustomEmptyPage.Icon then
v=
ad.Image(g.CustomEmptyPage.Icon,g.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
v.Size=
UDim2.fromOffset(g.CustomEmptyPage.IconSize or 48,g.CustomEmptyPage.IconSize or 48)
end

local w=ae("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=g.UIElements.ContainerFrame,
},{
ae("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),











v,
g.CustomEmptyPage.Title and ae("TextLabel",{
AutomaticSize="XY",
Text=g.CustomEmptyPage.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ad.Font,Enum.FontWeight.Medium),
})or nil,
g.CustomEmptyPage.Desc and ae("TextLabel",{
AutomaticSize="XY",
Text=g.CustomEmptyPage.Desc,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.65,
BackgroundTransparency=1,
FontFace=Font.new(ad.Font,Enum.FontWeight.Regular),
})or nil,
})





local x
x=ad.AddSignal(g.UIElements.ContainerFrame.ChildAdded,function()
w.Visible=false
ad.ReleaseSignal(x)
end)
end)

if Window.Sidebar then Window:RefreshSidebarLayout(false)end
return g
end

function ah.OnChange(ai,b)
ah.OnChangeFunc=b
end

function ah.SelectTab(ai,b)
if ah.Tabs[b]and not ah.Tabs[b].Locked then
ah.SelectedTab=b

for g,l in next,ah.Tabs do
if not l.Locked then
ad.SetThemeTag(l.UIElements.Main,{
ImageTransparency="TabBorderTransparency",
},0.15)
if l.Border then
ad.SetThemeTag(l.UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparency",
},0.15)
end
ad.SetThemeTag(l.UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparency",
},0.15)
if l.UIElements.Icon and not l.IconColor then
ad.SetThemeTag(l.UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparency",
},0.15)
end
l.Selected=false
ad.Tween(l.UIElements.SelectionRail,0.14,{BackgroundTransparency=1,Size=UDim2.fromOffset(3,6)}):Play()
if l.UIElements.Icon and not l.IconColor then ad.SetThemeTag(l.UIElements.Icon.ImageLabel,{ImageColor3='TabIcon'},0.14)end
end
end
ad.SetThemeTag(ah.Tabs[b].UIElements.Main,{
ImageColor3="TabBackgroundActive",
ImageTransparency="TabBackgroundActiveTransparency",
},0.15)
if ah.Tabs[b].Border then
ad.SetThemeTag(ah.Tabs[b].UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparencyActive",
},0.15)
end
ad.SetThemeTag(ah.Tabs[b].UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparencyActive",
},0.15)
if ah.Tabs[b].UIElements.Icon and not ah.Tabs[b].IconColor then
ad.SetThemeTag(ah.Tabs[b].UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparencyActive",
},0.15)
end
ah.Tabs[b].Selected=true
ad.Tween(ah.Tabs[b].UIElements.SelectionRail,0.18,{BackgroundTransparency=0,Size=UDim2.fromOffset(3,20)}):Play()
if ah.Tabs[b].UIElements.Icon and not ah.Tabs[b].IconColor then ad.SetThemeTag(ah.Tabs[b].UIElements.Icon.ImageLabel,{ImageColor3='Primary'},0.14)end


for g,l in pairs(ah.Containers)do l.Visible=false end
local g=ah.Containers[b]
g.AnchorPoint=Vector2.new(0,0.012)
g.Visible=true
ad.Tween(g,0.16,{AnchorPoint=Vector2.new(0,0)}):Play()

ah.OnChangeFunc(b)
end
end

return ah end function a.Y()

local aa={}


local ab=a.load'e'
local ac=ab.New
local ad=ab.Tween

local ae=a.load'X'

function aa.New(af,ag,ah,ai,b)
local g={
Title=af.Title or"Section",
Icon=af.Icon,
IconThemed=af.IconThemed,
Opened=af.Opened or false,

HeaderSize=42,
IconSize=18,

Expandable=false,
}

local l
if g.Icon then
l=ab.Image(
g.Icon,
g.Icon,
0,
ah,
"Section",
true,
g.IconThemed,
"TabSectionIcon"
)

l.Size=UDim2.new(0,g.IconSize,0,g.IconSize)
l.ImageLabel.ImageTransparency=.25
end

local n=ab.Icon"chevron-down"
local o=ac("Frame",{
Size=UDim2.new(0,g.IconSize,0,g.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ac("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=n and n[1],
ImageRectSize=n and n[2]and n[2].ImageRectSize,
ImageRectOffset=n and n[2]and n[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local p=ac("Frame",{
Size=UDim2.new(1,0,0,g.HeaderSize),
BackgroundTransparency=1,
Parent=ag,
ClipsDescendants=true,
},{
ac("TextButton",{
Size=UDim2.new(1,0,0,g.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
l,
ac("TextLabel",{
Text=g.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
l and(-g.IconSize-10)*2
or(-g.IconSize-10),

1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=.7,

TextWrapped=true
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
o,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,g.HeaderSize)
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,b.Gap),
VerticalAlignment="Bottom",
}),
})
})


function g.Tab(q,r)
if not g.Expandable then
g.Expandable=true
o.Visible=true
end
r.Parent=p.Content
return ae.New(r,ai)
end

function g.Open(q)
if g.Expandable then
g.Opened=true
ad(p,0.33,{
Size=UDim2.new(1,0,0,g.HeaderSize+(p.Content.AbsoluteSize.Y/ai))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ad(o.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function g.Close(q)
if g.Expandable then
g.Opened=false
ad(p,0.26,{
Size=UDim2.new(1,0,0,g.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(o.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

ab.AddSignal(p.TextButton.MouseButton1Click,function()
if g.Expandable then
if g.Opened then
g:Close()
else
g:Open()
end
end
end)

ab.AddSignal(p.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if g.Opened then
g:Open()
end
end)

if g.Opened then
ab.Spawn(function()
task.wait()
g:Open()
end)
end



return g
end


return aa end function a.Z()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
ProgressBar="chart-bar",
}end function a._()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local ab={
Margin=8,
Padding=9,
}

local ac=a.load'e'
local ad=ac.New
local ae=ac.Tween

function ab.new(af,ag,ah)
local ai={
IconSize=18,
Padding=14,
Radius=12,
Width=400,
MaxHeight=380,

Icons=a.load'Z',
}

local b=ad("TextBox",{
Text="",
PlaceholderText="Find a tool or setting...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((ai.IconSize*2)+(ai.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ac.Font,Enum.FontWeight.Regular),
TextSize=15,
})

local g=ac.Icon"x"
local l=ad("ImageLabel",{
Image=g and g[1],
ImageRectSize=g and g[2]and g[2].ImageRectSize,
ImageRectOffset=g and g[2]and g[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ai.IconSize,0,ai.IconSize),
},{
ad("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})

local n=ad("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ad("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ad("UIPadding",{
PaddingTop=UDim.new(0,ai.Padding),
PaddingLeft=UDim.new(0,ai.Padding),
PaddingRight=UDim.new(0,ai.Padding),
PaddingBottom=UDim.new(0,ai.Padding),
}),
})

local o=ac.Icon"search"
local p=ac.NewRoundFrame(ai.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ac.NewRoundFrame(ai.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,

Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ad("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{








ad("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ad("ImageLabel",{
Image=o and o[1],
ImageRectSize=o and o[2]and o[2].ImageRectSize,
ImageRectOffset=o and o[2]and o[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ai.IconSize,0,ai.IconSize),
}),
b,
l,
ad("UIListLayout",{
Padding=UDim.new(0,ai.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ad("UIPadding",{
PaddingLeft=UDim.new(0,ai.Padding),
PaddingRight=UDim.new(0,ai.Padding),
}),
}),
}),
ad("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ad("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
n,
ad("UISizeConstraint",{
MaxSize=Vector2.new(ai.Width,ai.MaxHeight),
}),
}),
ad("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local q=ad("Frame",{
Size=UDim2.new(0,ai.Width,0,0),
AutomaticSize="Y",
Parent=ag,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,

ZIndex=99999999,
},{
ad("UIScale",{
Scale=0.9,
}),
p,















})

local function CreateSearchTab(r,s,t,u,v,w)
local x=ac.Icon(t)
local y=ad("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=u or nil,
},{
ac.NewRoundFrame(ai.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ac.NewRoundFrame(ai.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{








ad("UIPadding",{
PaddingTop=UDim.new(0,ai.Padding-2),
PaddingLeft=UDim.new(0,ai.Padding),
PaddingRight=UDim.new(0,ai.Padding),
PaddingBottom=UDim.new(0,ai.Padding-2),
}),
ad("ImageLabel",{
Image=x and x[1],
ImageRectSize=x and x[2]and x[2].ImageRectSize,
ImageRectOffset=x and x[2]and x[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ai.IconSize,0,ai.IconSize),
}),
ad("Frame",{
Size=UDim2.new(1,-ai.IconSize-ai.Padding,0,0),
BackgroundTransparency=1,
},{
ad("TextLabel",{
Text=r,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ac.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ad("TextLabel",{
Text=s or"",
Visible=s and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ac.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ad("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ad("UIListLayout",{
Padding=UDim.new(0,ai.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ad("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-ai.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=v,

},{
ac.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ad("Frame",{
Size=UDim2.new(1,-ai.Padding-2,0,0),
Position=UDim2.new(0,ai.Padding+2,0,0),
BackgroundTransparency=1,
},{
ad("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ad("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})



y.Main.Size=UDim2.new(
1,
0,
0,
y.Main.Outline.Frame.Desc.Visible
and(((ai.Padding-2)*2)+y.Main.Outline.Frame.Title.TextBounds.Y+6+y.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ai.Padding-2)*2)+y.Main.Outline.Frame.Title.TextBounds.Y)
)

ac.AddSignal(y.Main.MouseEnter,function()
ae(y.Main,0.04,{ImageTransparency=0.95}):Play()

end)
ac.AddSignal(y.Main.InputEnded,function()
ae(y.Main,0.08,{ImageTransparency=1}):Play()

end)
ac.AddSignal(y.Main.MouseButton1Click,function()
if w then
w()
end
end)

return y
end

local function ContainsText(r,s)
if not s or s==""then
return false
end

if not r or r==""then
return false
end

local t=string.lower(r)
local u=string.lower(s)

return string.find(t,u,1,true)~=nil
end

local function Search(r)
if not r or r==""then
return{}
end

local s={}
for t,u in next,af.Tabs do
local v=ContainsText(u.Title or"",r)
local w={}

for x,y in next,u.Elements do
if y.__type~="Section"then
local z=ContainsText(y.Title or"",r)
local A=ContainsText(y.Desc or"",r)

if z or A then
w[x]={
Title=y.Title,
Desc=y.Desc,
Original=y,
__type=y.__type,
Index=x,
}
end
end
end

if v or next(w)~=nil then
s[t]={
Tab=u,
Title=u.Title,
Icon=u.Icon,
Elements=w,
}
end
end
return s
end

ac.AddSignal(n.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()

ae(n,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
n.UIListLayout.AbsoluteContentSize.Y+(ai.Padding*2),
0,
ai.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()






end)

function ai.Open(r)
ac.Spawn(function()
p.Frame.Visible=true
q.Visible=true
ae(q.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function ai.Close(r,s)
ac.Spawn(function()
ah()
p.Frame.Visible=false
ae(q.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
q.Visible=false
if s then
q:Destroy()
end
end)
end

ac.AddSignal(l.TextButton.MouseButton1Click,function()
ai:Close(true)
end)

ai:Open()

function ai.Search(r,s)
s=s or""

local t=Search(s)

n.Visible=true
p.Frame.Results.Frame.Visible=true
for u,v in next,n:GetChildren()do
if v.ClassName~="UIListLayout"and v.ClassName~="UIPadding"then
v:Destroy()
end
end

if t and next(t)~=nil then
for u,v in next,t do
local w=ai.Icons.Tab
local x=CreateSearchTab(v.Title,nil,w,n,true,function()
ai:Close()
af:SelectTab(u)
end)
if v.Elements and next(v.Elements)~=nil then
for y,z in next,v.Elements do
local A=ai.Icons[z.__type]
CreateSearchTab(
z.Title,
z.Desc,
A,
x:FindFirstChild"ParentContainer"and x.ParentContainer.Frame
or nil,
false,
function()
ai:Close()
af:SelectTab(u)
if v.Tab.ScrollToTheElement then

v.Tab:ScrollToTheElement(z.Index)
end

end
)

end
end
end
elseif s~=""then
ad("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ac.Font,Enum.FontWeight.Medium),
Parent=n,
Name="NotFound",
})
else
n.Visible=false
p.Frame.Results.Frame.Visible=false
end
end

ac.AddSignal(b:GetPropertyChangedSignal"Text",function()
ai:Search(b.Text)
end)

return ai
end

return ab end function a.aa()


local aa=a.load'e'
local ab,ac=aa.New,aa.Tween
local ad={}
function ad.Mount(ae,af,ag)
local ah=ag.Banner
local ai=type(ah)=='table'and table.clone(ah)or{}
if ah==false then ai.Enabled=false end
if ai.Enabled==nil then ai.Enabled=true end
ai.Title=ai.Title or'Huss Hub'
ai.Subtitle=ai.Subtitle or'FRAMEWORK PREVIEW'
ai.Height=math.clamp(tonumber(ai.Height)or 96,64,200)
ai.Image=ai.Image or''
ai.AnimatedAccent=ai.AnimatedAccent==true
ae.BannerConfig=ai
ae.ExpandedSideBarWidth=math.clamp(tonumber(ag.SideBarWidth or ag.SidebarWidth)or 212,168,320)
ae.CollapsedSideBarWidth=math.clamp(tonumber(ag.CollapsedSideBarWidth)or 72,64,112)
ae.SidebarCollapsed=false
local b=ab('Frame',{Name='HussBanner',Parent=ae.UIElements.SideBarContainer,
Size=UDim2.new(1,-16,0,ai.Height),Position=UDim2.fromOffset(8,0),ClipsDescendants=true,
ThemeTag={BackgroundColor3='BannerBackground'}},{ab('UICorner',{CornerRadius=UDim.new(0,10)})})
local g=ab('ImageLabel',{Name='BannerImage',Parent=b,Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,Image='',ImageTransparency=0.25})
local l=ab('Frame',{Name='ImageScrim',Parent=b,Size=UDim2.fromScale(1,1),
BackgroundColor3=Color3.fromRGB(13,15,19),BackgroundTransparency=0.25,Visible=false})
local n=ab('Frame',{Name='PurpleInset',Parent=b,Position=UDim2.new(1,-51,0,0),
Size=UDim2.new(0,51,1,0),BackgroundTransparency=0.86,ThemeTag={BackgroundColor3='Secondary'}})
ab('Frame',{Name='InsetLine',Parent=n,Size=UDim2.new(0,1,1,0),BackgroundTransparency=0.55,
ThemeTag={BackgroundColor3='Secondary'}})
local o=ab('TextLabel',{Name='BannerSubtitle',Parent=b,Text=ai.Subtitle,
Position=UDim2.fromOffset(14,14),Size=UDim2.new(1,-28,0,12),BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),TextSize=9,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,ThemeTag={TextColor3='BannerMuted'}})
local p=ab('TextLabel',{Name='BannerTitle',Parent=b,Text=ai.Title,
Position=UDim2.fromOffset(14,32),Size=UDim2.new(1,-28,0,27),BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Bold),TextSize=23,TextXAlignment=Enum.TextXAlignment.Left,
TextTruncate=Enum.TextTruncate.AtEnd,ThemeTag={TextColor3='Text'}})
local q=ab('TextLabel',{Name='BannerVersion',Parent=b,Text='v'..af.Version,
Position=UDim2.new(0,24,1,-23),Size=UDim2.new(1,-38,0,12),BackgroundTransparency=1,
FontFace=Font.new(aa.Font),TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,
ThemeTag={TextColor3='BannerMuted'}})
local r=ab('Frame',{Name='BannerStatusDot',Parent=b,Position=UDim2.new(0,14,1,-19),
Size=UDim2.fromOffset(4,4),ThemeTag={BackgroundColor3='Primary'}},
{ab('UICorner',{CornerRadius=UDim.new(1,0)})})
local s=ab('Frame',{Name='BannerAccent',Parent=b,Position=UDim2.new(0,0,1,-2),
Size=UDim2.new(0.62,0,0,2),BackgroundTransparency=0.15,ThemeTag={BackgroundColor3='Primary'}})
ab('Frame',{Name='BannerSecondary',Parent=b,Position=UDim2.new(0.62,0,1,-2),
Size=UDim2.new(0.38,0,0,2),BackgroundTransparency=0.35,ThemeTag={BackgroundColor3='Secondary'}})
ae.UIElements.Banner=b
local t
local function animateAccent()
if t then t:Cancel();t=nil end
s.BackgroundTransparency=0.15
if ai.AnimatedAccent and not aa.ReducedMotion and ai.Enabled and not ae.Closed then
t=ac(s,1.8,{BackgroundTransparency=0.55},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true)
t:Play()
end
end
local function compact()
local u=ae.SidebarCollapsed
o.Visible=not u;q.Visible=not u and ai.Height>=84;r.Visible=q.Visible;n.Visible=not u
p.Text=u and'Huss'or ai.Title
p.TextSize=u and 13 or 23
p.Position=u and UDim2.fromOffset(4,0)or UDim2.fromOffset(14,32)
p.Size=u and UDim2.fromScale(1,1)or UDim2.new(1,-28,0,27)
p.TextXAlignment=u and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
if ae.UIElements.SearchButton then
local v=ae.UIElements.SearchButton.Frame.Frame
v.TextLabel.Visible=not u
v.UIPadding.PaddingLeft=UDim.new(0,u and 17 or 12)
v.TextLabel.TextSize=13
end
if ae.TabModule then
for v,w in ipairs(ae.TabModule.Tabs)do
w.UIElements.Main.Frame.TextLabel.Visible=not u
w.UIElements.Main.Frame.UIPadding.PaddingLeft=UDim.new(0,u and 15 or w.TabPaddingX)
end
end
end
local function layout(u)
local v=ae.SidebarCollapsed and ae.CollapsedSideBarWidth or ae.ExpandedSideBarWidth
ae.SideBarWidth=v
local w=ae.HideSearchBar and 0 or 42
local x=ai.Enabled and(ae.SidebarCollapsed and 48 or ai.Height)or 0
local y=w+x+(ai.Enabled and 10 or 0)
b.Visible=ai.Enabled
b.Position=UDim2.fromOffset(8,w)
b.Size=UDim2.new(1,-16,0,x)
local z=UDim2.new(0,v,1,-ae.Topbar.Height-(ae.User.Enabled and 74 or 0))
local A=UDim2.new(1,-v,1,-ae.Topbar.Height)
if u then
ac(ae.UIElements.SideBarContainer,0.22,{Size=z}):Play()
ac(ae.UIElements.MainBar,0.22,{Size=A}):Play()
else ae.UIElements.SideBarContainer.Size=z;ae.UIElements.MainBar.Size=A end
local B=ae.UIElements.SideBar
B.AnchorPoint=Vector2.zero;B.Position=UDim2.fromOffset(0,y)
B.Size=UDim2.new(1,ae.ScrollBarEnabled and-3 or 0,1,-y)
ae.UIElements.SideBarContainer.Content.Size=UDim2.new(1,0,1,-y)
if ae.UIElements.SearchButton then
ae.UIElements.SearchButton.Position=UDim2.fromOffset(8,0)
ae.UIElements.SearchButton.Size=UDim2.new(1,-16,0,32)
ae.UIElements.SearchButton:SetAttribute('Compact',ae.SidebarCollapsed)
end
compact();animateAccent()
end
function ae.SetBanner(u,v)
local w=table.clone(ai)
if type(v)=='boolean'then w.Enabled=v
else
assert(type(v)=='table','Banner expects a table or boolean')
for x,y in pairs(v)do w[x]=y end
end
w.Height=math.clamp(tonumber(w.Height)or 96,64,200)
assert(type(w.Title)=='string'and type(w.Subtitle)=='string','Banner text must be a string')
assert(type(w.Enabled)=='boolean','Banner.Enabled must be boolean')
local x=w.Image or''
if type(x)=='number'then x='rbxassetid://'..tostring(x)end
assert(type(x)=='string'and(x==''or x:match'^rbxassetid://%d+$'or x:match'^rbxasset://'),
'Banner.Image expects a Roblox content ID')
for y,z in pairs(w)do ai[y]=z end
g.Image=x;g.Visible=x~='';l.Visible=x~=''
p.Text=ai.Title;o.Text=ai.Subtitle
layout(false)
return u
end
function ae.SetSideBarWidth(u,v)
assert(type(v)=='number'and v==v,'Sidebar width must be a number')
u.ExpandedSideBarWidth=math.clamp(v,168,320);layout(true);return u
end
ae.SetSidebarWidth=ae.SetSideBarWidth
function ae.CollapseSidebar(u,v)
u.SidebarCollapsed=v==true;layout(true);return u
end
function ae.RefreshSidebarLayout(u,v)layout(v==true)end
function ae.SetAccentAnimation(u,v)ai.AnimatedAccent=v==true;animateAccent();return u end
ae:SetBanner(ai)
return{Frame=b,Refresh=layout,Pause=function()if t then t:Cancel();t=nil end end,
Resume=animateAccent}
end
return ad end function a.ab()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab=aa(game:GetService"UserInputService")
aa(game:GetService"RunService")
local ac=aa(game:GetService"Players")

local ad=workspace.CurrentCamera

local ae=a.load'l'

local af=a.load'e'
local ag=af.New
local ah=af.Tween


local ai=a.load'r'.New
local b=a.load'n'.New
local g=a.load's'.New
local l=a.load't'

local n=a.load'u'



return function(o)
assert(not o.Background,"Background media is disabled in Phase 1")
local p={
Title=o.Title or"UI Library",
Author=o.Author,
Icon=o.Icon,
IconSize=o.IconSize or 22,
IconThemed=o.IconThemed,
IconRadius=o.IconRadius or 0,
Folder=o.Folder,
Resizable=o.Resizable~=false,
Background=o.Background,
BackgroundImageTransparency=o.BackgroundImageTransparency or 0,
ShadowTransparency=o.ShadowTransparency or 0.6,
User=o.User or{},
Footer=o.Footer or{},
Topbar=o.Topbar or{Height=52,ButtonsType="Default"},

Size=o.Size,

MinSize=o.MinSize or Vector2.new(560,350),
MaxSize=o.MaxSize or Vector2.new(850,560),

TopBarButtonIconSize=o.TopBarButtonIconSize,

ToggleKey=o.ToggleKey,
ElementsRadius=o.ElementsRadius,
Radius=o.Radius or 12,
Transparent=o.Transparent or false,
HideSearchBar=o.HideSearchBar~=false,
ScrollBarEnabled=o.ScrollBarEnabled or false,
SideBarWidth=o.SideBarWidth or o.SidebarWidth or 212,
Acrylic=o.Acrylic or false,
NewElements=o.NewElements or false,
IgnoreAlerts=o.IgnoreAlerts or false,
HidePanelBackground=o.HidePanelBackground or false,
AutoScale=o.AutoScale~=false,
OpenButton=o.OpenButton,
DragFrameSize=160,

Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=16,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=o.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=o.Resizable~=false,
IsOpenButtonEnabled=true,

CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=7,

TopBarButtons={},
AllElements={},

ElementConfig={},

PendingFlags={},

IsToggleDragging=false,
}

p.UICorner=p.Radius

p.TopBarButtonIconSize=p.TopBarButtonIconSize or(p.Topbar.ButtonsType=="Mac"and 11 or 16)

p.ElementConfig={
UIPadding=(p.NewElements and 10 or 13),
UICorner=p.ElementsRadius or 9,
}

local q=p.Size or UDim2.new(0,580,0,460)
p.Size=UDim2.new(
q.X.Scale,
math.clamp(q.X.Offset,p.MinSize.X,p.MaxSize.X),
q.Y.Scale,
math.clamp(q.Y.Offset,p.MinSize.Y,p.MaxSize.Y)
)

if p.Topbar=={}then
p.Topbar={Height=52,ButtonsType="Default"}
end



local r=ag("UICorner",{
CornerRadius=UDim.new(0,p.UICorner),
})

if p.Folder then
p.ConfigManager=n:Init(p)
end

if p.Acrylic then local
s=ae.AcrylicPaint{UseAcrylic=p.Acrylic}

p.AcrylicPaint=s
end

local s=ag("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
ag("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local t=af.Icon"expand"
local u=af.NewRoundFrame(p.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
ag("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=t and t[1],
ImageRectOffset=t and t[2]and t[2].ImageRectPosition,
ImageRectSize=t and t[2]and t[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local v=af.NewRoundFrame(p.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})









p.UIElements.SideBar=ag("ScrollingFrame",{
Size=UDim2.new(
1,
p.ScrollBarEnabled and-3-(p.UIPadding/2)or 0,
1,
not p.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
ag("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
ag("UIPadding",{



PaddingBottom=UDim.new(0,p.UIPadding/2),
}),
ag("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,p.Gap),
}),
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,p.UIPadding/2),
PaddingRight=UDim.new(0,p.UIPadding/2),
PaddingBottom=UDim.new(0,p.UIPadding/2),
}),

})

p.UIElements.SideBarContainer=ag("Frame",{
Size=UDim2.new(
0,
p.SideBarWidth,
1,
p.User.Enabled and-p.Topbar.Height-42-(p.UIPadding*2)or-p.Topbar.Height
),
Position=UDim2.new(0,0,0,p.Topbar.Height),
BackgroundTransparency=1,
Visible=true,
},{
ag("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not p.HideSearchBar and-45-p.UIPadding or-p.UIPadding/2),
Position=UDim2.new(0,0,1,-p.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
}),
p.UIElements.SideBar,
})

if p.ScrollBarEnabled then
g(
p.UIElements.SideBar,
p.UIElements.SideBarContainer.Content,
p,
3,
o.WindUI
)
end

p.UIElements.MainBar=ag("Frame",{
Size=UDim2.new(1,-p.SideBarWidth,1,-p.Topbar.Height),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
af.NewRoundFrame(p.UICorner-(p.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="PanelBackground",
ImageTransparency="PanelBackgroundTransparency",
},


ZIndex=3,
Name="Background",
Visible=not p.HidePanelBackground,
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,p.UIPadding/2),
PaddingRight=UDim.new(0,p.UIPadding/2),
PaddingBottom=UDim.new(0,p.UIPadding/2),
}),
})

local w=ag("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if ab.TouchEnabled and not ab.KeyboardEnabled then
p.IsPC=false
elseif ab.KeyboardEnabled then
p.IsPC=true
else
p.IsPC=nil
end







local x
if p.User.Enabled then
local function GetUserThumb()local
y=ac:GetUserThumbnailAsync(
p.User.Anonymous and 1 or ac.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return y
end

x=ag("TextButton",{
Size=UDim2.new(
0,
p.UIElements.SideBarContainer.AbsoluteSize.X-(p.UIPadding/2),
0,
42+p.UIPadding
),
Position=UDim2.new(0,p.UIPadding/2,1,-(p.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=p.User.Enabled or false,
},{
af.NewRoundFrame(p.UICorner-(p.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ag("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
af.NewRoundFrame(p.UICorner-(p.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
ag("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
ag("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ag("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ag("TextLabel",{
Text=p.User.Anonymous and"Anonymous"or ac.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
ag("TextLabel",{
Text=p.User.Anonymous and"anonymous"or ac.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
ag("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
ag("UIListLayout",{
Padding=UDim.new(0,p.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ag("UIPadding",{
PaddingLeft=UDim.new(0,p.UIPadding/2),
PaddingRight=UDim.new(0,p.UIPadding/2),
}),
}),
})

function p.User.Enable(y)
p.User.Enabled=true
ah(
p.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,p.SideBarWidth,1,-p.Topbar.Height-42-(p.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
x.Visible=true
end
function p.User.Disable(y)
p.User.Enabled=false
ah(
p.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,p.SideBarWidth,1,-p.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
x.Visible=false
end
function p.User.SetAnonymous(y,z)
if z~=false then
z=true
end
p.User.Anonymous=z
x.UserIcon.ImageLabel.Image=GetUserThumb()
x.UserIcon.Frame.DisplayName.Text=z and"Anonymous"or ac.LocalPlayer.DisplayName
x.UserIcon.Frame.UserName.Text=z and"anonymous"or ac.LocalPlayer.Name
end

if p.User.Enabled then
p.User:Enable()
else
p.User:Disable()
end

if p.User.Callback then
af.AddSignal(x.MouseButton1Click,function()
p.User.Callback()
end)
af.AddSignal(x.MouseEnter,function()
ah(x.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ah(x.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
af.AddSignal(x.InputEnded,function()
ah(x.UserIcon,0.04,{ImageTransparency=1}):Play()
ah(x.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local y
local z

local A=false
local B


local C=af.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
ag("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(D)
return ag("TextLabel",{
Text=D,
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=p.UIElements.Main and p.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end

local D
local E

if p.Author then
D=createAuthor(p.Author)
end

local F=ag("TextLabel",{
Text=p.Title,
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})

p.UIElements.Main=ag("Frame",{
Size=UDim2.new(p.Size.X.Scale,p.Size.X.Offset,0,0),
Position=p.Position,
BackgroundTransparency=1,
Parent=o.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,

},{
o.WindUI.UIScaleObj,
p.AcrylicPaint and p.AcrylicPaint.Frame or nil,
w,
af.NewRoundFrame(p.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},

},{
B,
C,
s,
}),




r,
u,
v,
ag("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
ag("UICorner",{
CornerRadius=UDim.new(0,p.UICorner),
}),
p.UIElements.SideBarContainer,
p.UIElements.MainBar,

x,

z,
ag("Frame",{
Size=UDim2.new(1,0,0,p.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
y,






ag("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
ag("UIListLayout",{
Padding=UDim.new(0,p.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ag("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
ag("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
F,
D,
}),
ag("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
ag("CanvasGroup",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Center",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
AutomaticSize="Y",
Visible=false,
},{



ag("ScrollingFrame",{
Name="Holder",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),


},{

ag("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,p.UIPadding/2),
}),
}),
}),
ag("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(p.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(p.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
ag("UIListLayout",{
Padding=UDim.new(0,p.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
ag("UIPadding",{
PaddingTop=UDim.new(0,p.UIPadding),
PaddingLeft=UDim.new(
0,
p.Topbar.ButtonsType=="Default"and p.UIPadding or p.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,p.UIPadding),
}),
}),
}),
})

af.AddSignal(p.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local G=0
local H=p.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/o.WindUI.UIScale

G=p.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/o.WindUI.UIScale
if p.Topbar.ButtonsType~="Default"then
G=G+H+p.UIPadding-4
end

p.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,G+(p.UIPadding/o.WindUI.UIScale),0.5,0)
p.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(
1,
-G
-(p.UIPadding/o.WindUI.UIScale)
-(p.Topbar.ButtonsType=="Default"and H+p.UIPadding or 0),
1,
0
)
end)

if p.Topbar.ButtonsType~="Default"then
af.AddSignal(p.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
p.UIElements.Main.Main.Topbar.Left.Position=UDim2.new(
0,
(p.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X/o.WindUI.UIScale)+p.UIPadding-4,
0,
0
)
end)
end

function p.CreateTopbarButton(G,H,I,J,K,L,M,N)
local O=af.Image(
I,
I,
0,
p.Folder,
"WindowTopbarIcon",
p.Topbar.ButtonsType=="Default"and true or false,
L,
"WindowTopbarButtonIcon"
)
O.Size=p.Topbar.ButtonsType=="Default"
and UDim2.new(0,N or p.TopBarButtonIconSize,0,N or p.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
O.AnchorPoint=Vector2.new(0.5,0.5)
O.Position=UDim2.new(0.5,0,0.5,0)
O.ImageLabel.ImageTransparency=p.Topbar.ButtonsType=="Default"and 0 or 1

if p.Topbar.ButtonsType~="Default"then
O.ImageLabel.ImageColor3=af.GetTextColorForHSB(M or Color3.fromHex"#8B5CF6")
end

local P=af.NewRoundFrame(
p.Topbar.ButtonsType=="Default"and p.UICorner-(p.UIPadding/2)or 999,
"Squircle",
{
Size=p.Topbar.ButtonsType=="Default"
and UDim2.new(0,p.Topbar.Height-16,0,p.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=K or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=p.Topbar.ButtonsType~="Default"and(M or Color3.fromHex"#ff3030")or nil,
ThemeTag=p.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=p.Topbar.ButtonsType=="Default"and 1 or 0,
},
{












O,
ag("UIScale",{
Scale=1,
}),
},
true
)

local Q=ag("Frame",{
Size=p.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,p.Topbar.Height-16,0,p.Topbar.Height-16),
BackgroundTransparency=1,
Parent=p.UIElements.Main.Main.Topbar.Right,
LayoutOrder=K or 999,
},{
P,
})



p.TopBarButtons[100-K]={
Name=H,
Object=Q,
}

af.AddSignal(P.MouseButton1Click,function()
if J then
J()
end
end)
af.AddSignal(P.MouseEnter,function()
if p.Topbar.ButtonsType=="Default"then
ah(P,0.15,{ImageTransparency=0.93}):Play()


else

ah(
O.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ah(O,0.1,{
Size=UDim2.new(
0,
N or p.TopBarButtonIconSize,
0,
N or p.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

af.AddSignal(P.MouseButton1Down,function()
ah(P.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

af.AddSignal(P.MouseLeave,function()
if p.Topbar.ButtonsType=="Default"then
ah(P,0.1,{ImageTransparency=1}):Play()


else

ah(
O.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ah(
O,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

af.AddSignal(P.InputEnded,function()
ah(P.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

return P
end

function p.Topbar.Button(G,H:{
Name:string,
Icon:string,
Callback:any,
LayoutOrder:number,
IconThemed:boolean,
Color:Color3,
IconSize:number,
})
return p:CreateTopbarButton(
H.Name,
H.Icon,
H.Callback,
H.LayoutOrder or 0,
H.IconThemed,
H.Color,
H.IconSize
)
end



local G=af.Drag(
p.UIElements.Main,
{p.UIElements.Main.Main.Topbar,C.Frame},
function(G,H)
if not p.Closed then
if G and H==C.Frame then
ah(C,0.1,{ImageTransparency=0.35}):Play()
else
ah(C,0.2,{ImageTransparency=0.8}):Play()
end
p.Position=p.UIElements.Main.Position
p.Dragging=G
end
end
)

if not A and p.Background and typeof(p.Background)=="table"then
local H=ag"UIGradient"
for I,J in next,p.Background do
H[I]=J
end

p.UIElements.BackgroundGradient=af.NewRoundFrame(p.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=p.UIElements.Main.Background,
ImageTransparency=p.Transparent and o.WindUI.TransparencyValue or 0,
},{
H,
})
end














p.OpenButtonMain=a.load'v'.New(p)

af.Spawn(function()
if p.Icon then
local H=ag("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=p.UIElements.Main.Main.Topbar.Left,
})

E=af.Image(
p.Icon,
p.Title,
p.IconRadius,
p.Folder,
"Window",
true,
p.IconThemed,
"WindowTopbarIcon"
)
E.Parent=H
E.Size=UDim2.new(0,p.IconSize,0,p.IconSize)
E.Position=UDim2.new(0.5,0,0.5,0)
E.AnchorPoint=Vector2.new(0.5,0.5)

p.OpenButtonMain:SetIcon(p.Icon)











else
p.OpenButtonMain:SetIcon(p.Icon)

end
end)

function p.SetToggleKey(H,I)
p.ToggleKey=I
end

function p.SetTitle(H,I)
p.Title=I
F.Text=I
end

function p.SetAuthor(H,I)
p.Author=I
if not D then
D=createAuthor(p.Author)
end

D.Text=I
end

function p.SetSize(H,I)
if typeof(I)=="UDim2"then
p.Size=I

ah(p.UIElements.Main,0.08,{Size=I},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function p.SetBackgroundImage(H,I)
p.UIElements.Main.Background.ImageLabel.Image=I
end
function p.SetBackgroundImageTransparency(H,I)
if B and B:IsA"ImageLabel"then
B.ImageTransparency=math.floor(I*10+0.5)/10
end
p.BackgroundImageTransparency=math.floor(I*10+0.5)/10
end

function p.SetBackgroundTransparency(H,I)
local J=math.floor(tonumber(I)*10+0.5)/10
o.WindUI.TransparencyValue=J
p:ToggleTransparency(J>0)
end

local H
local I
af.Icon"minimize"
af.Icon"maximize"

p:CreateTopbarButton(
"Fullscreen",
p.Topbar.ButtonsType=="Mac"and"rbxassetid://127426072704909"or"maximize",
function()
p:ToggleFullscreen()
end,
(p.Topbar.ButtonsType=="Default"and 998 or 999),
true,
Color3.fromHex"#60C762",
p.Topbar.ButtonsType=="Mac"and 9 or nil
)

local function SetSize(J)
ah(p.UIElements.Main,0.45,{
Size=not p.IsFullscreen and I or UDim2.new(
0,
(o.WindUI.ScreenGui.AbsoluteSize.X-20)/o.WindUI.UIScale,
0,
(o.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/o.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ah(
p.UIElements.Main,
0.45,
{Position=not p.IsFullscreen and H or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end

function p.ToggleFullscreen(J)
local K=p.IsFullscreen

G:Set(K)

if not K then
H=p.UIElements.Main.Position
I=p.UIElements.Main.Size

p.CanResize=false
else
if p.Resizable then
p.CanResize=true
end
end

p.IsFullscreen=not K

SetSize(true)
end

af.AddSignal(o.WindUI.ScreenGui:GetPropertyChangedSignal"AbsoluteSize",function()
if p.IsFullscreen then
SetSize()
end
end)

p:CreateTopbarButton("Minimize","minus",function()
if p.Close then
p:Close()
end






















end,(p.Topbar.ButtonsType=="Default"and 997 or 998),nil,Color3.fromHex"#F4C948")

function p.OnOpen(J,K)
p.OnOpenCallback=K
end
function p.OnClose(J,K)
p.OnCloseCallback=K
end
function p.OnDestroy(J,K)
p.OnDestroyCallback=K
end

if o.WindUI.UseAcrylic then
p.AcrylicPaint.AddParent(p.UIElements.Main)
end

function p.SetIconSize(J,K)
local L
if typeof(K)=="number"then
L=UDim2.new(0,K,0,K)
p.IconSize=K
elseif typeof(K)=="UDim2"then
L=K
p.IconSize=K.X.Offset
end

if E then
E.Size=L
end
end


p.VisibilityGeneration=0
function p.Open(J)
if p.Destroyed then return end
p.VisibilityGeneration+=1
p.Closed=false
if p.Sidebar then p.Sidebar.Resume()end
o.WindUI.ScreenGui.Enabled=true
o.WindUI.DropdownGui.Enabled=true
o.WindUI.TooltipGui.Enabled=true
o.WindUI.NotificationGui.Enabled=true
p.UIElements.Main.Visible=true
p.UIElements.Main.Main.Visible=true
ah(p.UIElements.Main,0.22,{Size=p.Size}):Play()
ah(p.UIElements.Main.Background,0.18,{ImageTransparency=p.Transparent and o.WindUI.TransparencyValue or 0}):Play()
ah(w,0.2,{ImageTransparency=p.ShadowTransparency}):Play()
G:Set(true)
p.CanResize=p.Resizable
p.CanDropdown=true
if p.OpenButtonMain then p.OpenButtonMain:Visible(false)end
if p.OnOpenCallback then af.SafeCallback(p.OnOpenCallback)end
end
function p.Close(J)
if p.Destroyed then return{Destroy=function()end}end
p.VisibilityGeneration+=1
local K=p.VisibilityGeneration
p.Closed=true
if p.Sidebar then p.Sidebar.Pause()end
p.CanDropdown=false
p.CanResize=false
G:Set(false)
o.WindUI.DropdownGui.Enabled=false
o.WindUI.TooltipGui.Enabled=false
o.WindUI.NotificationGui.Enabled=false
ah(p.UIElements.Main,0.16,{Size=UDim2.fromOffset(p.Size.X.Offset*0.98,p.Size.Y.Offset*0.98)}):Play()
ah(w,0.16,{ImageTransparency=1}):Play()
af.Delay(af.ReducedMotion and 0 or 0.17/af.AnimationSpeed,function()
if K==p.VisibilityGeneration and p.Closed then
p.UIElements.Main.Visible=false
o.WindUI.ScreenGui.Enabled=false
end
end)
if p.OnCloseCallback then af.SafeCallback(p.OnCloseCallback)end
return{Destroy=function()o.WindUI:Destroy()end}
end
function p.Destroy(J)o.WindUI:Destroy()end
function p.Toggle(J)if p.Closed then J:Open()else J:Close()end end

function p.ToggleTransparency(J,K)

p.Transparent=K
o.WindUI.Transparent=K

p.UIElements.Main.Background.ImageTransparency=K and o.WindUI.TransparencyValue or 0


end

function p.LockAll(J)
for K,L in next,p.AllElements do
if L.Lock then
L:Lock()
end
end
end
function p.UnlockAll(J)
for K,L in next,p.AllElements do
if L.Unlock then
L:Unlock()
end
end
end
function p.GetLocked(J)
local K={}

for L,M in next,p.AllElements do
if M.Locked then
table.insert(K,M)
end
end

return K
end
function p.GetUnlocked(J)
local K={}

for L,M in next,p.AllElements do
if M.Locked==false then
table.insert(K,M)
end
end

return K
end

function p.GetUIScale(J,K)
return o.WindUI.UIScale
end

function p.SetUIScale(J,K)
o.WindUI.UIScale=K
ah(o.WindUI.UIScaleObj,0.2,{Scale=K},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return p
end

function p.SetToTheCenter(J)
ah(
p.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return p
end

function p.SetCurrentConfig(J,K)
p.CurrentConfig=K
end

do
local J=40
local K=ad.ViewportSize
local L=Vector2.new(p.Size.X.Offset,p.Size.Y.Offset)

if not p.IsFullscreen and p.AutoScale then
local M=K.X-(J*2)
local N=K.Y-(J*2)

local O=M/L.X
local P=N/L.Y

local Q=math.min(O,P)

local R=0.3
local S=1.0

local T=math.clamp(Q,R,S)

local U=p:GetUIScale()or 1
local V=0.05

if math.abs(T-U)>V then
p:SetUIScale(T)
end
end
end

if p.OpenButtonMain and p.OpenButtonMain.Button then
af.AddSignal(p.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


p:Open()
end)
end

af.AddSignal(ab.InputBegan,function(J,K)
if K or o.WindUI.CapturingKey then
return
end

if p.ToggleKey then
if J.KeyCode==p.ToggleKey then
p:Toggle()
end
end
end)

af.Spawn(function()

p:Open()
end)

function p.EditOpenButton(J,K)
return p.OpenButtonMain:Edit(K)
end

if p.OpenButton and typeof(p.OpenButton)=="table"then
p:EditOpenButton(p.OpenButton)
end

local J=a.load'X'
local K=a.load'Y'
local L=J.Init(p,o.WindUI,o.WindUI.TooltipGui)
L:OnChange(function(M)
p.CurrentTab=M
end)

p.TabModule=L

function p.Tab(M,N)
N.Parent=p.UIElements.SideBar.Frame
return L.New(N,o.WindUI.UIScale)
end

function p.SelectTab(M,N)
L:SelectTab(N)
end

function p.Section(M,N)
return K.New(
N,
p.UIElements.SideBar.Frame,
p.Folder,
o.WindUI.UIScale,
p
)
end

function p.IsResizable(M,N)
p.Resizable=N
p.CanResize=N
end

function p.SetPanelBackground(M,N)
if typeof(N)=="boolean"then
p.HidePanelBackground=N

p.UIElements.MainBar.Background.Visible=N

if L then
for O,P in next,L.Containers do
P.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,p.HidePanelBackground and 20 or 10)
P.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,p.HidePanelBackground and 20 or 10)
P.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,p.HidePanelBackground and 20 or 10)
P.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,p.HidePanelBackground and 20 or 10)
end
end
end
end

function p.Divider(M)
local N=ag("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local O=ag("Frame",{
Parent=p.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
N,
})

return O
end

local M=a.load'm'
function p.Dialog(N,O)
local P={
Title=O.Title or"Dialog",
Width=O.Width or 320,
Content=O.Content,
Buttons=O.Buttons or{},

TextPadding=14,
}
local Q=M.Create(false,"Dialog",p,o.WindUI,p.UIElements.Main.Main)

Q.UIElements.Main.Size=UDim2.new(0,P.Width,0,0)

local R=ag("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=Q.UIElements.Main,
},{
ag("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,Q.UIPadding),
}),
})

local S=ag("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=R,
},{
ag("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,Q.UIPadding),
VerticalAlignment="Center",
}),
ag("UIPadding",{
PaddingTop=UDim.new(0,P.TextPadding/2),
PaddingLeft=UDim.new(0,P.TextPadding/2),
PaddingRight=UDim.new(0,P.TextPadding/2),
}),
})

local T
if O.Icon then
T=af.Image(
O.Icon,
P.Title..":"..O.Icon,
0,
p,
"Dialog",
true,
O.IconThemed
)
T.Size=UDim2.new(0,22,0,22)
T.Parent=S
end

Q.UIElements.UIListLayout=ag("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=Q.UIElements.Main,
})

ag("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=Q.UIElements.Main,
})

Q.UIElements.Title=ag("TextLabel",{
Text=P.Title,
TextSize=20,
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,T and-26-Q.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=S,
})
if P.Content then
ag("TextLabel",{
Text=P.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=R,
},{
ag("UIPadding",{
PaddingLeft=UDim.new(0,P.TextPadding/2),
PaddingRight=UDim.new(0,P.TextPadding/2),
PaddingBottom=UDim.new(0,P.TextPadding/2),
}),
})
end

local U=ag("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local V=ag("Frame",{
Size=UDim2.new(1,0,0,36),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=Q.UIElements.Main,
LayoutOrder=4,
},{
U,






})

local W={}

for X,Y in next,P.Buttons do
local Z=
b(Y.Title,Y.Icon,Y.Callback,Y.Variant,V,Q,true)
table.insert(W,Z)
Z.Size=UDim2.new(1,0,1,0)
end





















































Q:Open()

return Q
end

local N=false

p:CreateTopbarButton("Close","x",function()
if not N then
if not p.IgnoreAlerts then
N=true

p:Dialog{

Title="Close Window",
Content="Do you want to close this window? You will not be able to open it again.",
Buttons={
{
Title="Cancel",

Callback=function()
N=false
end,
Variant="Secondary",
},
{
Title="Close Window",

Callback=function()
N=false
p:Destroy()
end,
Variant="Primary",
},
},
}
else
p:Destroy()
end
end
end,(p.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")

function p.Tag(O,P)
if p.UIElements.Main.Main.Topbar.Center.Visible==false then
p.UIElements.Main.Main.Topbar.Center.Visible=true
end
P.Window=p
return l:New(P,p.UIElements.Main.Main.Topbar.Center.Holder)
end

local O=o.WindUI.GenerateGUID()

local function startResizing(P)
if p.CanResize then
isResizing=true
u.Active=true
initialSize=p.UIElements.Main.Size
initialInputPosition=P.Position


ah(s.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

af.AddSignal(P.Changed,function()
if P.UserInputState==Enum.UserInputState.End then
if o.WindUI.CurrentInput and o.WindUI.CurrentInput~=O then
return
end

o.WindUI.CurrentInput=nil

isResizing=false
u.Active=false


ah(s.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

af.AddSignal(s.InputBegan,function(P)
if
P.UserInputType==Enum.UserInputType.MouseButton1
or P.UserInputType==Enum.UserInputType.Touch
then
if o.WindUI.CurrentInput and o.WindUI.CurrentInput~=O then
return
end
o.WindUI.CurrentInput=O

if p.CanResize then
startResizing(P)
end
end
end)

af.AddSignal(ab.InputChanged,function(P)
if
P.UserInputType==Enum.UserInputType.MouseMovement
or P.UserInputType==Enum.UserInputType.Touch
then
if isResizing and p.CanResize then
local Q=P.Position-initialInputPosition
local R=UDim2.new(0,initialSize.X.Offset+Q.X*2,0,initialSize.Y.Offset+Q.Y*2)

R=UDim2.new(
R.X.Scale,
math.clamp(R.X.Offset,p.MinSize.X,p.MaxSize.X),
R.Y.Scale,
math.clamp(R.Y.Offset,p.MinSize.Y,p.MaxSize.Y)
)

ah(p.UIElements.Main,0.08,{
Size=R,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

p.Size=R
end
end
end)

af.AddSignal(s.MouseEnter,function()
if o.WindUI.CurrentInput and o.WindUI.CurrentInput~=O then
return
end
if not isResizing then
ah(s.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
af.AddSignal(s.MouseLeave,function()
if o.WindUI.CurrentInput and o.WindUI.CurrentInput~=O then
return
end
if not isResizing then
ah(s.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local P=0
local Q=0.4
local R
local S=0

function onDoubleClick()
p:SetToTheCenter()
end

af.AddSignal(C.Frame.MouseButton1Up,function()
local T=tick()
local U=p.Position

S=S+1

if S==1 then
P=T
R=U

af.Spawn(function()
task.wait(Q)
if S==1 then
S=0
R=nil
end
end)
elseif S==2 then
if T-P<=Q and U==R then
onDoubleClick()
end

S=0
R=nil
P=0
else
S=1
P=T
R=U
end
end)



if not p.HideSearchBar then
local T=a.load'_'
local U=false





















local V=ai("Search tools","search",p.UIElements.SideBarContainer,true)
p.UIElements.SearchButton=V
V.Size=UDim2.new(1,-p.UIPadding/2,0,39)
V.Position=UDim2.new(0,p.UIPadding/2,0,0)

af.AddSignal(V.MouseButton1Click,function()
if U then
return
end

T.new(p.TabModule,p.UIElements.Main,function()

U=false
if p.Resizable then
p.CanResize=true
end

ah(v,0.1,{ImageTransparency=1}):Play()
v.Active=false
end)
ah(v,0.1,{ImageTransparency=0.65}):Play()
v.Active=true

U=true
p.CanResize=false
end)
end



function p.DisableTopbarButtons(T,U)
for V,W in next,U do
for X,Y in next,p.TopBarButtons do
if Y.Name==W then
Y.Object.Visible=false
end
end
end
end



























p.Sidebar=a.load'aa'.Mount(p,o.WindUI,o)
p:CreateTopbarButton('Sidebar','panel-left',function()p:CollapseSidebar(not p.SidebarCollapsed)end,996)
return p
end end function a.ac()


local aa={}
function aa.Card(ab,ac,ad,ae,af)
local ag=ac:Paragraph{Title=ad,Desc=ae}
if af then
local ah=ab.Creator
local ai=ah.New('TextLabel',{Name='Status',Parent=ag.ParagraphFrame.UIElements.Title,Text=af,
FontFace=Font.new(ah.Font,Enum.FontWeight.Medium),TextSize=9,
ThemeTag={TextColor3='StatusText',BackgroundColor3='StatusBackground'},
Size=UDim2.fromOffset(76,20),Position=UDim2.new(1,8,0,0)},
{ah.New('UICorner',{CornerRadius=UDim.new(0,5)})})
ag.ParagraphFrame.UIElements.Title.Size=UDim2.new(1,-90,0,0)
ai:SetAttribute('HussStatus',true)
end
return ag
end
function aa.Tooltip(ab,ac,ad)
local ae=ab.Creator;local af=ae.New('TextLabel',{Parent=ab.TooltipGui,Text=ad,Visible=false,TextSize=12,
FontFace=Font.new(ae.Font),TextColor3=Color3.fromRGB(235,238,244),BackgroundColor3=Color3.fromRGB(38,42,50),
Size=UDim2.fromOffset(250,34),ZIndex=100},{ae.New('UICorner',{CornerRadius=UDim.new(0,7)})})
local ag=0
ae.AddSignal(ac.MouseEnter,function()
ag+=1;local ah=ag
ae.Delay(0.4,function()
if ah~=ag or not ac.Parent then return end
af.Position=UDim2.fromOffset(ac.AbsolutePosition.X,ac.AbsolutePosition.Y+ac.AbsoluteSize.Y+5)
af.Visible=true;af.TextTransparency=1;ae.Tween(af,0.12,{TextTransparency=0}):Play()
end)
end)
ae.AddSignal(ac.MouseLeave,function()ag+=1;af.Visible=false end)
return af
end
function aa.Search(ab,ac)
local ad=ac:Input{Title='Search components',Placeholder='Type a component name',Callback=function(ad)
for ae,af in ipairs(ac.Elements)do
if af.ElementFrame and af.Title~='Search components'then
af.ElementFrame.Visible=ad==''or string.find(string.lower(af.Title or''),string.lower(ad),1,true)~=nil
end
end
end}
return ad
end
return aa end end

local aa={
Window=nil,
Theme=nil,
Creator=a.load'e',
LocalizationModule=a.load'f',
NotificationModule=a.load'g',
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

ConfigManager=nil,
Version="0.0.0",

Services={},

OnThemeChangeFunction=nil,

cloneref=nil,
UIScaleObj=nil,

CreateWindow=nil,

CurrentInput=nil,
}

local ab=(cloneref or clonereference or function(ab)
return ab
end)

aa.cloneref=ab

local ac=ab(game:GetService"HttpService")
local ad=ab(game:GetService"Players")
ab(game:GetService"CoreGui")
ab(game:GetService"RunService")
local ae=ab(game:GetService"UserInputService")

function aa.GenerateGUID()
return ac:GenerateGUID(false)
end

local af=aa.GenerateGUID()

aa.Creator.AddSignal(ae.InputBegan,function(ag,ah)




aa.Creator.Spawn(function()
if
ag.UserInputType==Enum.UserInputType.MouseButton1
or ag.UserInputType==Enum.UserInputType.Touch
then
if aa.CurrentInput and aa.CurrentInput~=af then
return
end

aa.CurrentInput=af


end
end)
end)
aa.Creator.AddSignal(ae.InputEnded,function(ag,ah)
if ag.UserInputType==Enum.UserInputType.MouseButton1 or ag.UserInputType==Enum.UserInputType.Touch then
if aa.CurrentInput and aa.CurrentInput~=af then
return
end

aa.CurrentInput=nil
end
end)

local ag=ad.LocalPlayer or nil

local ah=ac:JSONDecode(a.load'h')
aa.Version=ah.version
aa.UpstreamVersion="1.6.66"

local ai=aa.Creator

local b=ai.New




local g=a.load'l'

local l=protectgui or(syn and syn.protect_gui)or function()end

local n=assert(ag,"Huss Hub must initialize on the client"):WaitForChild"PlayerGui"

local o=b("UIScale",{
Scale=aa.UIScale,
})

aa.UIScaleObj=o

aa.ScreenGui=b("ScreenGui",{
Name="HussHub",
Parent=n,
IgnoreGuiInset=true,
ScreenInsets="None",
DisplayOrder=50,
},{

b("Folder",{
Name="Window",
}),






b("Folder",{
Name="KeySystem",
}),
b("Folder",{
Name="Popups",
}),
b("Folder",{
Name="ToolTips",
}),
})

aa.NotificationGui=b("ScreenGui",{
Name="HussHub/Notifications",
DisplayOrder=60,
ScreenInsets="None",
Parent=n,
IgnoreGuiInset=true,
})
aa.DropdownGui=b("ScreenGui",{
Name="HussHub/Dropdowns",
DisplayOrder=70,
ScreenInsets="None",
Parent=n,
IgnoreGuiInset=true,
})
aa.TooltipGui=b("ScreenGui",{
Name="HussHub/Tooltips",
DisplayOrder=80,
ScreenInsets="None",
Parent=n,
IgnoreGuiInset=true,
})
l(aa.ScreenGui)
l(aa.NotificationGui)
l(aa.DropdownGui)
l(aa.TooltipGui)

ai.Init(aa)

function aa.SetParent(p,q)
if aa.ScreenGui then
aa.ScreenGui.Parent=q
end
if aa.NotificationGui then
aa.NotificationGui.Parent=q
end
if aa.DropdownGui then
aa.DropdownGui.Parent=q
end
if aa.TooltipGui then
aa.TooltipGui.Parent=q
end
end
math.clamp(aa.TransparencyValue,0,1)

local p=aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(q,r)
r.Holder=p.Frame
r.Window=aa.Window

return aa.NotificationModule.New(r)
end

function aa.SetNotificationLower(q,r)
p.SetLower(r)
end

function aa.SetFont(q,r)
ai.UpdateFont(r)
end

function aa.OnThemeChange(q,r)
aa.OnThemeChangeFunction=r
end

function aa.AddTheme(q,r)
aa.Themes[r.Name]=r
return r
end

function aa.SetTheme(q,r)
if aa.Themes[r]then
aa.Theme=aa.Themes[r]
ai.SetTheme(aa.Themes[r])

if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(r)
end

return aa.Themes[r]
end
return nil
end

function aa.GetThemes(q)
return aa.Themes
end
function aa.GetCurrentTheme(q)
return aa.Theme.Name
end
function aa.GetTransparency(q)
return aa.Transparent or false
end
function aa.GetWindowSize(q)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(q,r)
return aa.LocalizationModule:New(r,ai)
end

function aa.SetLanguage(q,r)
if ai.Localization then
return ai.SetLanguage(r)
end
return false
end

function aa.ToggleAcrylic(q,r)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=r
aa.Window.AcrylicPaint.Model.Transparency=r and 0.98 or 1
if r then
g.Enable()
else
g.Disable()
end
end
end

function aa.Gradient(q,r,s)
local t={}
local u={}

for v,w in next,r do
local x=tonumber(v)
if x then
x=math.clamp(x/100,0,1)

local y=w.Color
if typeof(y)=="string"and string.sub(y,1,1)=="#"then
y=Color3.fromHex(y)
end

local z=w.Transparency or 0

table.insert(t,ColorSequenceKeypoint.new(x,y))
table.insert(u,NumberSequenceKeypoint.new(x,z))
end
end

table.sort(t,function(v,w)
return v.Time<w.Time
end)
table.sort(u,function(v,w)
return v.Time<w.Time
end)

if#t<2 then
table.insert(t,ColorSequenceKeypoint.new(1,t[1].Value))
table.insert(u,NumberSequenceKeypoint.new(1,u[1].Value))
end

local v={
Color=ColorSequence.new(t),
Transparency=NumberSequence.new(u),
}

if s then
for w,x in pairs(s)do
v[w]=x
end
end

return v
end

function aa.Popup(q,r)
r.WindUI=aa
return a.load'o'.new(r,aa.ScreenGui.Popups)
end

aa.Themes=a.load'p'(aa,ai)

for q,r in pairs(a.load'q'())do aa.Themes[q]=r end
ai.Themes=aa.Themes

aa:SetTheme"HussGraphite"
aa:SetLanguage(ai.Language)

function aa.CreateWindow(q,r)
local s=a.load'ab'


r.WindUI=aa
r.Window=aa.Window
r.Parent=aa.ScreenGui.Window

if aa.Window then
warn"You cannot create more than one window"
return
end



local t=aa.Themes[r.Theme or"HussGraphite"]


ai.SetTheme(t)

assert(not r.KeySystem,"Huss Hub is keyless")

local u=s(r)

aa.Transparent=r.Transparent
aa.Window=u

if r.Acrylic then
g.init()
end













return u
end

function aa.Card(q,r,s,t,u)
return a.load'ac'.Card(q,r,s,t,u)
end
function aa.ComponentSearch(q,r)
return a.load'ac'.Search(q,r)
end
function aa.Tooltip(q,r,s)
return a.load'ac'.Tooltip(q,r,s)
end
function aa.Destroy(q)
if q.Destroyed then return end
q.Destroyed=true
if q.Window then q.Window.Destroyed=true end
q.Creator.DisconnectAll()
for r,s in ipairs{q.ScreenGui,q.NotificationGui,q.DropdownGui,q.TooltipGui}do s:Destroy()end
q.Window=nil
end
return aa