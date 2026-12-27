SCREEN_LIB=true
local S=dofile("../../../optimizer/screen.lua")
for _,f in ipairs({"eviscerate_master_at_arms","eviscerate_acolyte","eviscerate_acolyte_agnar","eviscerate_acolyte_mageblood","eviscerate_master_at_arms_mageblood"}) do
 local h=io.open("../../../tests/builds/"..f..".xml"); local x=h:read("*a"); h:close()
 loadBuildFromXML(x,"z"); build.buildFlag=true; runCallback("OnFrame"); local a=build.calcsTab.mainOutput.TotalDPS
 for _,on in ipairs({1,0}) do
 S.applyConfig(); build.configTab.input.useFrenzyCharges=true
 if on==0 then for _,g in ipairs(build.skillsTab.socketGroupList) do for _,e in ipairs(g.gemList) do if e.nameSpec=="Withering Touch" then e.enabled=false end end build.skillsTab:ProcessSocketGroup(g) end end
 build.configTab:BuildModList(); build.buildFlag=true; runCallback("OnFrame"); local o=build.calcsTab.mainOutput
 print("CF",f,on==1 and "config" or "sin Withering Touch",a,o.TotalDPS,o.Rage,o.MaximumRage) end end
