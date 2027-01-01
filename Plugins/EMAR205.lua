-- EMAR 205 2.0. Use Card only. A plugin-specified payment forces cash in 0.3.69.
local cardPercent=50
local retryPercent=3
local attempt=false
local function bare(name)
  return name and (name:gsub("^%[[KG]%] ",""))
end
local total,count,card=0,0,0
local function cents(v) return math.floor(100*(tonumber(v) or 0)+0.5) end
-- Project Lublin tariff, EMAR order. No changes to the map files.
local codes={"30","U30","24h","U24","CEN"}
local cenPercent=0  -- optional percentage of buyers requesting CEN
local tariff={
  {name="Bilet półgodzinny",price=2.80,lo=24,hi=200},
  {name="Bilet ulgowy 30 minutowy",price=1.40,lo=1,hi=24},
  {name="Bilet 24 godzinny",price=13.00,lo=24,hi=200},
  {name="Bilet 24 godzinny ulgowy",price=6.50,lo=1,hi=24},
  {name="Bilet jednoprzejazdowy (w strefie płatnego parkowania)",price=1.00,lo=200,hi=1},
}
local function same(t,name,price)
  return t and name and price~=nil and t.name==bare(name):match("^%s*(.-)%s*$") and cents(t.price)==cents(price)
end
local function indexOf(name,price)
  for i,t in ipairs(tariff) do if same(t,name,price) then return i end end
end
local function choose(p)
  if cenPercent>0 and omsi.util.random(1,100)<=cenPercent then return 5 end
  local age=tonumber(p.age) or 30
  local pool={}
  for i,t in ipairs(tariff) do
    if age>=t.lo and age<=t.hi then pool[#pool+1]=i end
  end
  if #pool==0 then return 2 end
  return pool[omsi.util.random(1,#pool)]
end
local buyPercent=80
local warned=false
local function applyTicket(id,change)
  local ok,accepted,reason=pcall(omsi.people.set_ticket,id,change)
  if not (ok and accepted) and not warned then
    warned=true
    omsi.message("EMAR: zamowienie odrzucone / "..tostring(ok and reason or accepted),7)
  end
end
omsi.on("passenger_ticket",function(p)
  if not omsi.has_vehicle() or omsi.var("E5_step")==nil then return end
  local pack=omsi.bus.tickets() or {}
  if #pack==0 then
    if not warned then omsi.message("EMAR: brak biletow w taryfie mapy",7);warned=true end
    return
  end
  if omsi.util.random(1,100)>buyPercent then
    if p.kind~="none" then applyTicket(p.id,{kind="none"}) end
    return
  end
  local fare=tariff[choose(p)]
  local change={kind="buy",name=fare.name,price=fare.price,ticket=1}
  if p.ticket and p.ticket>=1 and p.ticket<=#pack then change.ticket=p.ticket end
  for i,t in ipairs(pack) do
    if same(fare,t.name,t.price) then change.ticket=i;break end
  end
  if omsi.var("E5_posV2")==1 then
    local iscard=omsi.var("E5_detached")~=1 and omsi.util.random(1,100)<=cardPercent
    change.name=(iscard and "[K] " or "[G] ")..fare.name
    if not iscard then
      local bills={fare.price,5,10,20,50}
      change.payment=math.max(fare.price,bills[omsi.util.random(1,#bills)])
    end
  end
  applyTicket(p.id,change)
end)
local function matches(name,price)
  local idx=omsi.var("E5_posIndex")
  return idx and cents(price)==omsi.var("E5_posPrice") and same(tariff[idx+1],name,price)
end
-- EMAR 205. The journal is local to this plugin, independent of game statistics.
local get,set,put=omsi.var,omsi.set_var,omsi.set_str
local journal="emar_dokumenty.csv"
local docs,last,loaded={},0,false
local function stamp()
  local d,t=omsi.world.date(),omsi.world.time()
  if not d or not t then return nil end
  local h=string.format("%02d:%02d",math.floor(t/3600)%24,math.floor(t/60)%60)
  return string.format("%02d.%02d.%04d %s",d.day,d.month,d.year,h),h
end
local base="111111100011001111111100000100101001000001101110101010101011101101110100101001011101101110100101001011101100000100111001000001111111101010101111111000000001011000000000111011111010111000100110010001100101100110100011110100111111111010101011001010000000100111100000100000111000000001010101101010111111101010111111111100000101011000010010101110101010101011101101110100000110001000101110101100100110001100000101011010001010111111101010110100011"
local diff={Z={193,211,212,215,219,220,234,239,253,255,256,257,258,263,283,284,304,305,325,346,347,350,368,372,409,410},R={193,197,199,200,212,213,215,219,221,232,233,236,242,254,256,260,263,305,325,346,347,350,388,389,410,430},
[11]={190,191,192,195,198,199,200,216,218,219,221,232,236,237,239,253,260,261,262,283,284,304,305,325,326,368,388,389,410,411,430,431},
[12]={191,193,194,197,199,200,211,220,232,236,240,241,242,253,254,257,261,262,263,283,284,305,325,346,367,389,410,412,430,431},
[13]={190,192,193,194,195,197,198,211,216,218,219,220,221,237,239,240,241,242,254,257,260,263,304,326,346,367,368,388,411,412},
[14]={195,197,198,200,211,212,213,218,219,221,237,239,253,254,258,260,262,263,283,284,304,325,346,347,367,368,388,409,431,432},
[15]={190,191,192,197,199,211,212,213,216,232,236,254,258,261,263,305,326,346,347,367,389,409,410,411,430,432},
[16]={191,193,194,195,198,199,212,213,218,219,220,221,232,236,237,239,240,241,242,257,258,260,261,304,305,347,368,388,389,409,410,412,430,432},
[17]={190,192,193,194,200,212,213,216,220,240,241,242,253,257,258,262,283,284,325,326,347,409,411,412,431,432},
[18]={190,198,199,212,214,218,219,220,232,237,239,240,242,254,257,261,262,263,284,304,305,346,347,368,388,389,430,433},
[19]={191,192,195,200,212,214,216,220,221,236,240,242,253,254,257,260,263,283,325,326,346,347,410,411,431,433},
[21]={190,191,193,199,211,214,232,233,234,235,236,240,241,255,258,261,284,304,305,325,327,347,367,368,389,431},
[22]={191,197,200,212,213,218,219,232,234,235,236,237,239,242,253,255,256,260,283,304,305,328,346,367,368,388,410,430},
[23]={190,193,197,199,200,211,212,213,214,218,219,233,237,239,240,241,242,253,256,258,260,261,283,284,325,327,328,346,347,388,389,410,430,431},
[24]={190,192,198,211,213,215,219,232,234,235,237,239,240,241,242,253,254,255,256,261,262,283,284,305,347,348,368,389,409,410,430,431},
[25]={191,192,193,198,199,213,214,215,219,233,236,237,239,242,253,254,256,258,262,283,304,325,327,348,367,409,410,430},
[26]={190,191,192,197,198,200,211,212,215,218,236,240,241,254,260,261,262,284,304,328,346,347,348,367,388,389,409,431},
[27]={192,193,197,198,199,200,212,214,215,218,232,233,234,235,254,255,258,260,262,305,325,327,328,346,348,368,388,409},
[28]={191,192,193,197,212,213,215,216,219,220,232,233,234,235,240,242,254,255,256,260,263,283,284,304,326,346,349,367,430,431},
[29]={190,192,197,199,211,212,213,214,215,216,219,220,236,241,242,254,256,258,260,261,263,283,305,325,326,327,346,347,349,368,389,430},
[31]={190,191,193,211,212,215,219,220,221,232,233,235,237,239,241,242,243,253,256,257,260,262,263,346,347,388,389,431},
[32]={190,191,192,199,212,214,215,216,220,221,232,234,239,240,241,242,244,253,254,255,258,261,263,325,347,367,389,409},
[33]={192,193,199,211,214,216,219,233,234,235,237,240,243,244,254,255,256,257,258,260,261,262,325,346,367,388,409,431},
[34]={190,191,193,194,197,199,200,211,216,218,219,220,221,234,235,236,239,240,241,242,253,254,256,260,264,325,326,367,368,410},
[35]={194,197,199,200,212,215,216,218,232,233,234,236,237,240,243,254,257,262,263,264,325,326,346,347,367,368,388,389,410,431},
[36]={192,193,194,197,200,211,212,214,215,218,219,232,235,236,244,255,256,258,260,261,263,264,326,347,368,389,409,410},
[37]={190,191,192,194,197,200,214,218,220,221,233,236,237,239,241,242,243,244,253,255,257,258,261,262,264,326,346,368,388,409,410,431},
[38]={191,192,194,195,198,199,200,211,212,214,219,221,233,234,235,237,239,240,241,253,254,255,260,261,262,265,304,326,368,409,410,430},
[39]={190,192,193,194,195,198,199,200,214,215,220,232,234,240,242,243,254,255,256,257,261,263,265,304,326,346,347,368,388,389,409,410,430,431},
[41]={159,190,197,199,200,211,212,213,214,218,220,235,237,239,253,254,256,257,261,263,284,305,325,346,389,409},
[42]={160,190,191,192,197,198,200,212,213,215,218,220,221,232,239,240,242,254,255,258,262,283,304,325,346,347,367,410},
[43]={159,160,191,192,198,199,211,214,215,221,232,235,237,240,242,253,255,256,257,258,261,262,263,283,284,304,305,347,367,389,409,410},
[44]={180,190,191,193,198,199,211,214,216,218,219,221,236,240,241,242,253,256,260,262,263,284,305,325,326,347,368,388},
[45]={159,180,191,193,197,198,200,212,213,216,219,220,221,235,236,237,239,240,241,242,254,257,260,261,262,326,346,347,368,388,389,409},
[46]={160,180,192,193,197,199,200,211,212,213,214,215,216,219,220,232,236,239,241,253,254,255,256,258,260,263,283,284,304,305,326,346,367,368,388,410},
[47]={159,160,180,190,192,193,215,216,218,219,232,235,236,237,241,255,257,258,260,261,283,304,325,326,367,368,388,389,409,410},
[48]={181,191,192,194,199,200,211,212,214,218,219,220,232,233,237,239,241,242,253,254,260,261,263,283,346,388,389,409,410,430},
[49]={159,181,190,191,192,194,197,213,219,232,233,235,241,242,256,257,260,283,284,305,325,388,410,430},
[51]={54,191,192,193,213,214,218,221,234,235,237,239,255,262,283,284,304,305,325,347,389,409},
[52]={55,193,199,211,213,214,215,219,232,233,234,235,240,253,255,256,263,283,284,304,305,346,367,410},
[53]={54,55,191,192,199,211,215,218,219,221,232,233,237,239,240,253,256,262,263,325,346,347,367,389,409,410},
[54]={75,192,200,211,212,216,233,235,239,241,254,255,256,260,283,284,304,305,325,326,346,347,368,388},
[55]={54,75,191,193,200,211,212,213,214,216,218,221,233,234,237,241,254,256,260,262,326,346,368,388,389,409},
[56]={55,75,192,193,199,200,212,213,214,215,216,219,232,234,239,240,241,253,254,260,263,325,326,347,367,368,388,410},
[57]={54,55,75,191,199,200,212,215,216,218,219,221,232,235,237,240,241,253,254,255,260,262,263,283,284,304,305,326,367,368,388,389,409,410},
[58]={76,190,192,193,194,211,212,213,214,220,232,234,240,241,255,256,261,262,283,284,305,346,347,388,389,409,410,430},
[59]={54,76,190,191,194,211,212,218,220,221,232,235,237,239,240,241,256,261,304,325,346,388,410,430},
[61]={31,191,193,195,199,214,215,216,218,219,220,234,236,237,239,242,253,257,261,283,284,305,326,346,347,388,410,430},
[62]={32,194,197,200,211,213,216,218,220,221,232,233,234,235,236,240,253,254,257,258,283,284,326,346,347,388,389,431},
[63]={31,32,191,193,194,195,197,199,200,211,213,214,215,219,221,232,233,235,237,239,240,242,254,258,261,305,389,410,430,431},
[64]={10,194,195,198,199,211,212,214,219,220,221,232,233,235,236,237,241,242,254,255,258,260,262,284,326,346,347,367,389,409},
[65]={10,31,191,193,194,198,211,212,215,216,218,221,232,233,234,235,239,241,253,254,255,257,258,260,261,262,283,305,367,388,389,409,410,430},
[66]={10,32,195,197,198,199,200,212,213,214,216,218,219,234,237,240,241,242,253,255,257,260,262,283,367,388,409,431},
[67]={10,31,32,191,193,197,198,200,212,213,215,220,236,239,240,241,255,260,261,262,284,305,326,346,347,367,409,410,430,431},
[68]={11,190,195,199,200,211,212,218,220,221,232,233,234,239,242,255,256,257,261,263,326,346,347,367,368,410},
[69]={11,31,190,191,193,200,211,212,214,215,216,219,221,232,233,236,237,253,255,256,263,283,284,305,367,368,388,430}}
local function qr(kind,id)
  local a={}
  for i=1,441 do a[i]=base:sub(i,i) end
  local function flip(t)
    for _,k in ipairs(t or {}) do a[k]=a[k]=="0" and "1" or "0" end
  end
  flip(diff[kind])
  local num=string.format("%06d",id)
  for i=1,6 do flip(diff[i*10+tonumber(num:sub(i,i))]) end
  for i=1,21 do put("E5_qr"..i,table.concat(a,"",(i-1)*21+1,i*21)) end
end
-- Simulation settings. No fiscal or banking connection.
local carrier="openOMSI"

local capacity=100
local pin=1234
local stateFile="emar_zmiana_v1.txt"
local st={active=0,driver="0247",line="-",tour="-",trip="-",cash=0,pos=0,n=0,refunds=0,roll=capacity,serial=0}
local keys={"active","driver","line","tour","trip","cash","pos","n","refunds","roll","serial"}
local function safe(v)
  local value=tostring(v or "-"):gsub("[;%c]"," ")
  return value:match("^%s*[=+@%-]") and value~="-" and ("'"..value) or value
end
local function save()
  local data={}
  for _,k in ipairs(keys) do data[#data+1]=safe(st[k]) end
  if not omsi.files.write(stateFile,table.concat(data,";")) then omsi.message("EMAR: brak zapisu zmiany",6);return false end
  return true
end
local restored=false
local function restore()
  if restored then return end
  if omsi.files.exists(stateFile) then
    local data=omsi.files.read(stateFile) or ""
    local i=0
    for v in data:gmatch("[^;]+") do
      i=i+1
      local k=keys[i]
      if k then if type(st[k])=="number" then st[k]=tonumber(v) or st[k] else st[k]=v end end
    end
  end
  restored=true
end
local function duty()
  local r=omsi.duty.get() or {}
  return {st.driver,"",safe(r.line),safe(r.tour),safe(r.trip)}
end
local labels={"Nr kierowcy","PIN kierowcy",[6]="Otworz zmiane"}
local form,err,previous=nil,nil,0
local function login()
  local stage=get("E5_step") or 0
  if stage==0 then form=nil;err=nil;previous=0;return end
  if not form then form=duty() end
  local n=get("E5_digits") or 0
  local value=n>0 and string.format("%0"..n.."d",get("E5_pin")) or ""
  if n~=previous then err=nil;previous=n end
  if get("E5_enter")==1 then
    set("E5_enter",0)
    if stage==2 and (n~=4 or tonumber(value)~=pin) then
      err="Bledny PIN";set("E5_buzz",1)
    elseif stage==1 and st.active==1 and n>0 and value~=st.driver then
      err="Zmiana "..st.driver;set("E5_buzz",1)
    elseif stage==6 then
      if st.active==0 then
        st.serial=st.serial+1
        st.cash,st.pos,st.n,st.refunds=0,0,0,0
      end
      st.driver,st.line,st.tour,st.trip=form[1],form[3],form[4],form[5]
      st.active=1
      if save() then set("E5_open",1);set("E5_step",0) else err="Blad zapisu" end
    else
      if stage~=2 and n>0 then form[stage]=value end
      stage=stage==1 and 2 or 6;err=nil;set("E5_step",stage)
    end
    set("E5_digits",0);set("E5_pin",0);previous=0;n=0;value=""
  end
  put("E5_prompt",stage==6 and (st.active==1 and "Wznow zmiane" or labels[6]) or labels[stage])
  put("E5_mask",stage==2 and (n==0 and "- - - -" or string.rep("*",n)) or (stage==6 and form[1] or (n>0 and value or form[stage])))
  put("E5_notice",err or (stage==6 and ("BILET = start") or "BILET = dalej"))
end
local prefix,currentMap="",nil
local function mapData()
  local name=omsi.map.name() or ""
  if currentMap==name then return end
  currentMap=name
  local code=0
  for i=1,#name do code=(code*131+name:byte(i))%2147483647 end
  prefix="lublin_map_"..string.format("%d",code).."_"
  carrier=name~="" and name:sub(1,21):gsub("[\194-\244][\128-\191]*$","") or "openOMSI"
  stateFile=prefix.."zmiana.txt"
  journal=prefix.."dokumenty.csv"
  docs,last,loaded={},0,false
  st={active=0,driver="0247",line="-",tour="-",trip="-",cash=0,pos=0,n=0,refunds=0,roll=capacity,serial=0}
  restored=false
  set("E5_offset",0);set("E5_list",0)
end
local function power()
  mapData()
  if get("E5_fares")~=5 then
    for i,t in ipairs(tariff) do
      set("E5_slot"..i,i-1)
      set("E5_price"..i,cents(t.price))
      put("E5_name"..i,t.name)
    end
    set("E5_fares",5)
  end
  restore()
  local h=(omsi.world.time() or 0)/3600
  set("E5_dusk",(h>=19 or h<6) and 2 or ((h>=17 or h<8) and 1 or 0))
  if get("E5_replace")==1 then
    st.roll=capacity;save();set("E5_replace",0);set("E5_lid",0);put("E5_info","Nowa rolka")
  end
  set("E5_pcs",st.roll)
  local _,time=stamp()
  put("E5_status",(time or "--:--").."  P"..st.roll)
  login()
end
local function pricePL(n) return (string.format("%.2f",n/100):gsub("%.",",")) end
local function more(date,id,refund,closing)
  local r=omsi.duty.get() or {}
  local stop=r.at_stop and r.next_stop or r.previous_stop
  if not closing then st.line,st.tour,st.trip=safe(r.line),safe(r.tour),safe(r.trip) end
  local route=stop and stop.name or omsi.str("E5_stopName")
  local v=omsi.bus.number()
  local function line(i,t) put("E5_row"..i,safe(t)) end
  line(1,carrier.." / SYMULACJA")
  line(2,"Linia "..st.line.."   Woz "..safe(v))
  line(3,"Kier. "..st.driver.."   Br. "..st.tour.." / "..st.trip)
  line(4,closing and ("Bilety "..st.n.."   Zwroty "..st.refunds) or safe(route))
  line(5,closing and ("Gotowka "..pricePL(st.cash)) or (refund and "Zwrot do biletu" or (get("E5_bycard")==1 and "KARTA" or "GOTOWKA")))
  line(6,closing and ("Karta "..pricePL(st.pos)) or ("Nr "..string.format("%06d",id)))
  line(7,closing and ("Obrot brutto "..pricePL(st.pos+st.cash)) or ("Zmiana "..st.serial))
  local time=math.floor(omsi.world.time() or 0)
  put("E5_stamp",date..string.format(":%02d",time%60))
  local kind=closing and "R" or (refund and "Z" or "B")
  qr(kind,id)
  set("E5_stripe",st.roll<=10 and 1 or 0)
  st.roll=st.roll-1
  if refund then st.refunds=st.refunds+1 end
  if closing then st.active=0 end
  save()
end
local function closeShift(date)
  local row=table.concat({date,st.serial,st.driver,st.line,st.tour,st.trip,st.n,st.cash,st.pos,st.refunds,st.cash+st.pos},";")
  if not omsi.files.append(prefix.."raporty_zmian.csv",row.."\n") then return "Blad raportu" end
  put("E5_heading","RAPORT ZMIANY")
  put("E5_receipt","KONIEC ZMIANY")
  put("E5_receiptprice",pricePL(st.cash+st.pos))
  put("E5_seq",tostring(st.serial))
  more(date,st.serial,false,true)
  set("E5_closing",1);set("E5_job",4)
end

local function loadDocs()
  if loaded then return true end
  if omsi.files.exists(journal) then
    local data=omsi.files.read(journal)
    if not data then return false end
    for line in data:gmatch("[^\r\n]+") do
      local k,id,date,amount,name=line:match("^(%u);(%d+);([^;]+);(%d+);(.*)$")
      if not id then return false end
      id=tonumber(id)
      if k=="B" then docs[id]={amount=tonumber(amount),name=name};last=math.max(last,id)
      elseif k=="Z" and docs[id] then docs[id].returned=true end
    end
  end
  loaded=true
  return true
end
local function document(job,date)
  if not date then return "Brak daty gry" end
  local manual=false
  if job==1 then
    local name,amount=omsi.bus.ticket_request()
    if get("E5_posV2")==1 then
      manual=not name or name==""
      if manual and get("E5_bycard")==1 then return "Anuluj POS" end
      if not manual and indexOf(name,amount)~=get("E5_idx")+1 then return "Sprawdz bilet" end
      if get("E5_cardOrder")==1 and get("E5_pos")~=3 then return "Czekaj na karte" end
      if get("E5_bycard")==1 and get("E5_cardOrder")~=1 then return "Anuluj POS" end
    end
    if name and name~="" and not indexOf(name,amount) then return "Inna taryfa" end
  end
  if get("E5_lid")~=0 then return "Zamknij pokrywe" end
  if st.roll<=0 then return "Brak rolki: M 9" end
  if job==5 then return closeShift(date) end
  if manual then
    local ticket=tariff[get("E5_idx")+1]
    if not ticket or cents(ticket.price)~=get("E5_unit") then return "Wybierz bilet" end
    -- Document zero is reserved for a print without a passenger.
    set("E5_doc",0)
    put("E5_heading","EMAR 205   /   BILET")
    put("E5_receipt",ticket.name)
    put("E5_receiptprice",pricePL(cents(ticket.price)))
    put("E5_seq","TEST")
    more(date,0,false,false)
    put("E5_row5","WYDRUK PROBNY")
    put("E5_row6","BEZ PLATNOSCI")
    set("E5_job",3)
    return
  end
  if not loadDocs() then return "Blad rejestru" end
  local refund=job==2
  local id=refund and get("E5_refNo") or last+1
  if id>999999 then return "Limit numerow" end
  local doc=docs[id]
  if refund then
    if not doc then return "Nie ma numeru" end
    if doc.returned then return "Juz zwrocono" end
    if get("E5_paper")==6 and id~=get("E5_doc") then return "Inny nr w kasie" end
  else
    local ticket=tariff[get("E5_idx")+1]
    if not ticket or cents(ticket.price)~=get("E5_unit") then return "Sprawdz taryfe" end
    doc={name=ticket.name:gsub('[%c;"]',' '),amount=cents(ticket.price)}
    if doc.name:match("^%s*[=+@%-]") then doc.name="'"..doc.name end
  end
  local row=string.format("%s;%d;%s;%d;%s\n",refund and "Z" or "B",id,date,doc.amount,doc.name)
  if not omsi.files.append(journal,row) then return "Blad zapisu" end
  if refund then doc.returned=true else docs[id]=doc;last=id end
  set("E5_doc",id)
  put("E5_seq",string.format("%06d",id))
  put("E5_posNum",string.format("%06d",id))
  put("E5_stamp",date)
  put("E5_heading",refund and "PROTOKOL ZWROTU" or "EMAR 205   /   BILET")
  put("E5_receipt",doc.name)
  put("E5_receiptprice",string.format("%s%.2f",refund and "-" or "",doc.amount/100):gsub("%.",","))
  more(date,id,refund,false)
  set("E5_job",job+2)
end
local clock,seen,settled
local desk={}
local function money(c)
  return c and string.format("%.2f",c/100):gsub("%.",",") or "—"
end
local pageKey
local function clearPage()
  if pageKey then omsi.ui.remove("emarFares");pageKey=nil end
end
local function fares(name,price)
  local t=tariff
  local match=indexOf(name,price)
  set("E5_autoIdx",(match or 0)-1)
  if get("E5_sleep")==1 or get("E5_paper")~=0 or get("E5_pending")==1 or get("E5_bycard")==1 or get("E5_refund")==1 or get("E5_menu")~=1 then clearPage();return end
  local lines={#t==0 and "Brak taryfy mapy" or "EMAR 205   /   Lublin"}
  for k=1,5 do
    local b=t[k]
    local label=b and string.format("%s   %.2f",b.name,b.price) or "—"
    lines[#lines+1]=string.format("%d   %s   %s",k,codes[k],label)
  end
  lines[#lines+1]="N normalny    U ulgowy"
  lines[#lines+1]="B zamówienie    C powrót"
  local key=table.concat(lines,"|")
  if key~=pageKey then
    pageKey=key
    local ch={}
    for i,row in ipairs(lines) do ch[i]={type="text",text=row,size=i==1 and 18 or 15} end
    local ok=omsi.ui.set("emarFares",{anchor="top_right",x=18,y=170,width=360,children=ch})
    if not ok then omsi.message(table.concat(lines," / "),6) end
  end
end
local function hide()
  if desk.label then omsi.ui.remove("emarDesk") end
  desk={}
end
local function serve(label,price)
  local raw=get("Till_Total")
  local a=raw and raw>0 and {total=cents(raw)} or nil
  if not label then hide() return end
  if desk.label~=label then
    desk={label=label,cost=cents(price),base=a and a.total,issued=0}
  end
  local d=desk
  if not d.sold then
    d.pos=get("E5_bycard")==1
    d.input=get("E5_cash") or 0
  end
  if a and d.base then
    local diff=a.total-d.base
    if diff>0 and (not d.peak or diff>d.peak) then d.peak=diff end
    if d.peak then d.issued=math.max(0,d.peak-diff) end
  end
  local amount=d.peak or (d.input>0 and d.input or nil)
  local left=amount and amount-d.cost-d.issued
  local kind=d.peak and "Zebrano" or (amount and "Wpisano" or "Wpłata")
  local lines={ "EMAR 205    /    "..(d.pos and "POS" or "KASA"),label }
  if d.pos then
    table.insert(lines,d.sold and "Płatność potwierdzona" or "Obsługa terminala")
  else
    if amount then table.insert(lines,kind.."    "..money(amount)) end
    if d.peak then
      table.insert(lines,"Wydano    "..money(d.issued))
      table.insert(lines,"Pozostało    "..money(math.max(0,left)))
    end
    table.insert(lines,d.failed and "Sprawdź resztę w grze" or "Reszta automatyczna")
  end
  local key=table.concat(lines,"|")
  if d.key~=key then
    d.key=key
    local ch={}
    for i,line in ipairs(lines) do ch[i]={type="text",text=line,size=i==1 and 14 or 17,weight=(i==2 or i==#lines) and "bold" or nil} end
    local ok=omsi.ui.set("emarDesk",{anchor="top_left",x=18,y=145,width=330,children=ch})
    if not ok then omsi.message(table.concat(lines," / "),4) end
  end
end
local function report(date,add)
  if not date then return end
  local day=date:sub(1,10)
  local file=prefix.."POS_"..day:gsub("%.","-")..".csv"
  if add then
    local row=string.format("%s;%06d;%d\n",date,get("E5_doc") or 0,add)
    if not omsi.files.append(file,row) then omsi.message("POS: brak zapisu raportu",5) end
    return
  end
  local data=omsi.files.exists(file) and omsi.files.read(file) or ""
  local sum,num=0,0
  for value in data:gmatch(";%d+;(%d+)[\r\n]+") do sum=sum+tonumber(value);num=num+1 end
  omsi.message(string.format("POS  %s  /  %d transakcji  /  %s",day,num,money(sum)),9)
  put("E5_info","POS "..num.." / "..money(sum))
  local idx=get("E5_idx") or -1
  local t=tariff[idx+1]
  put("E5_item",t and t.name or "Raport "..day)
  set("E5_report",0)
end
local function process(name,price)
  local date,h=stamp()
  if h~=clock then put("E5_clock",h or "--:--");clock=h end
  local job=get("E5_job")
  if job==1 or job==2 or job==5 then
    local ok,err=pcall(document,job,date)
    if not ok or err then
      put("E5_info",ok and err or "Blad rejestru")
      set("E5_job",0)
      omsi.message(ok and err or "EMAR: sprawdz dostep do zapisu",4)
    end
  end
  local label=name and name~="" and string.format("%s / %.2f",name,price or 0) or nil
  if get("E5_report")==1 then report(date) end
  fares(name,price)
  if get("E5_autoIdx") and get("E5_autoIdx")>=0 then
    local i=get("E5_autoIdx")+1
    local b=tariff[i]
    if b then label=string.format("%s / %.2f",codes[i].." | "..b.name,price or 0) end
  end
  if label and not indexOf(name,price) then
    label="Inna taryfa: sprawdz inne wtyczki"
  end
  if label and get("E5_posV2")==1 then
    if name:sub(1,4)=="[K] " then
      label=label..(get("E5_detached")==1 and "  /  KARTA Z KOLEJKI" or "  /  KARTA")
    elseif name:sub(1,4)=="[G] " then label=label.."  /  GOTÓWKA" end
  end
  serve(label,price)
  if seen~=label then
    seen,settled=label,nil
    if label then omsi.message("Zamowienie: "..label,8) end
  end
end

-- Only issue a ticket for a live request after the driver tears the print.
local serial,tries,nextTry,done=nil,0,0,false
local function finish(code)
  done=true
  omsi.set_var("E5_result",code)
end
omsi.every(0.1,function()
  if omsi.has_vehicle() and get("E5_step")~=nil then power() else clearPage();hide();form=nil;return end
  if omsi.var("E5_ready")~=1 then clearPage();hide();serial,clock,seen,settled=nil,nil,nil,nil return end
  omsi.set_var("E5_link",1)
  local pending=omsi.var("E5_pending")==1
  local name,price=omsi.bus.ticket_request()
  local iscard=name and name:sub(1,4)=="[K] "
  if get("E5_posV2")==1 then
    set("E5_buyer",name and name~="" and 1 or 0)
    set("E5_cardOrder",iscard and get("E5_detached")~=1 and 1 or 0)
  end
  process(name,price)
  if get("E5_posV2")==1 then
    if not name or name=="" or not iscard then attempt=false end
    if get("E5_pos")==2 and not attempt and iscard then
      attempt=true
      if omsi.util.random(1,100)<=retryPercent then set("E5_retry",1) end
    end
    if get("E5_pos")~=2 then set("E5_retry",0) end
  end
  local correct=not settled and matches(name,price)
  if get("E5_posV2")==1 and (get("E5_bycard")==1)~=(get("E5_cardOrder")==1) then correct=false end
  omsi.set_var("E5_matched",correct and (omsi.var("E5_posIndex")+1) or 0)
  if not pending then serial=nil return end
  local id=omsi.var("E5_issue")
  if not id or omsi.var("E5_result")~=0 then return end
  if id~=serial then serial,tries,nextTry,done=id,0,0,false end
  if done then return end
  if not name or name=="" then finish(2) return end
  if not correct then finish(3) return end
  local age=omsi.var("E5_wait") or 0
  if age>=nextTry and tries<3 and age<4 then
    if tries==0 then
      omsi.bus.action("change_take")
      if get("E5_bycard")~=1 then set("E5_collect",1) end
    end
    tries,nextTry=tries+1,age+1.25
    if not omsi.bus.action("ticket_give") then
      omsi.message("EMAR: brak akcji ticket_give",3);finish(2);return
    end
  end
end)
omsi.on("ticket_sold",function(name,price)
  local ours=not done and omsi.var("E5_pending")==1 and matches(name,price)
  local paid=ours and omsi.var("E5_bycard")==1
  if ours then
    finish(1)
    settled=true;attempt=false
    desk.sold=true; desk.pos=paid
    -- The POS selection does not set the game's payment type. Native card
    -- sales owe zero. Let the engine settle any outstanding cash balance.
    desk.failed=not omsi.bus.action("change_give")
    if desk.failed then omsi.message("Sprawdz reszte: Ctrl+T",4) end
  end
  if ours then
    st.n=st.n+1
    if paid then st.pos=st.pos+cents(price) else st.cash=st.cash+cents(price) end
    save()
  end
  if paid then
    card=card+(price or 0)
    report(stamp(),cents(price))
  end
  total=total+(price or 0)
  count=count+1
  local safe=tostring(name or ""):gsub('[%c;"]',' ')
  if safe:match("^%s*[=+@%-]") then safe="'"..safe end
  local d=omsi.util.date()
  local path=prefix.."sprzedaz_pos.csv"
  if not omsi.files.exists(path) then omsi.files.write(path,"data;bilet;kwota;tryb_terminala\n") end
  omsi.files.append(path,string.format("%04d-%02d-%02d %02d:%02d;%s;%.2f;%s\n",d.year,d.month,d.day,d.hour,d.minute,safe,price or 0,paid and "POS" or "poza POS"))
  omsi.ui.toast(string.format("%s / %.2f",safe,price or 0),{title=paid and "POS: sprzedano" or "Sprzedano bilet",seconds=3})
end)
omsi.input.hotkey("Ctrl+KeyJ",function()
  omsi.message(string.format("Sprzedaz: %d szt. / %.2f, w tym POS: %.2f",count,total,card),5)
end)
