-- Genera builds sintéticas (solo para probar el pipeline, no son builds reales).
-- Uso (desde vendor/PathOfBuilding-PoE2/src): luajit ../../../tests/make_fixtures.lua <carpeta_salida>
local outDir = assert(arg[1], "falta la carpeta de salida")
dofile("HeadlessWrapper.lua")
local specs = {
  -- classId, ascendId, nivel, habilidad
  { 7, 1, 90, "Spark 20/0  1\nArcane Tempo I 1/0  1" },
  { 7, 1, 85, "Spark 18/0  1" },
  { 7, 2, 90, "Fireball 20/0  1" },
  { 1, 1, 90, "Fireball 20/0  1\nFire Infusion I 1/0  1" },
  { 1, 3, 80, "Contagion 15/0  1" },
  { 1, 3, 92, "Contagion 20/0  1" },
}
for i, s in ipairs(specs) do
  newBuild()
  build.spec:SelectClass(s[1])
  build.spec:SelectAscendClass(s[2])
  build.characterLevel = s[3]
  build.characterLevelAutoMode = false
  build.skillsTab:PasteSocketGroup(s[4])
  build.buildFlag = true
  runCallback("OnFrame")
  local name = string.format("%s/%02d_%s.xml", outDir, i, (build.spec.curAscendClassName:gsub(" ", "_")))
  local f = assert(io.open(name, "w"))
  f:write(build:SaveDB("fixture"))
  f:close()
  io.stdout:write("@@FIXTURE@@ ", name, "\n")
end
