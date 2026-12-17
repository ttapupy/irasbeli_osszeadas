local console = require("user_io")
local step_by_step = true

local szamok = console.read_numbers({ 451, 866, 355 })
local eredeti_szamok = { table.unpack(szamok) }
local vegeredmeny = {}
local tovabbvitt = 0

-- ezek csak a printeléshez kellenek
local round = 1
local width = console.get_width(szamok)

-- Ez a lényeg:
local function egyes_levago(szam)
	local egyesek = szam % 10 -- maradékos osztás
	local tizesek = szam // 10 -- egészosztás tízzel

	return tizesek, egyesek
end

local function oszlop_osszeado(szam_lista)
	local eredmeny = 0

	for sorszam, szam in ipairs(szam_lista) do
		local tizesek, egyesek = egyes_levago(szam)

		eredmeny = eredmeny + egyesek
		szam_lista[sorszam] = tizesek
	end

	return eredmeny
end

local function maradt_e_szamjegy(szam_lista)
	for _, szam in ipairs(szam_lista) do
		if szam > 0 then
			return true
		end
	end

	return false
end

console.print_start(szamok)
step_by_step = console.wait_for_next()

while maradt_e_szamjegy(szamok) or tovabbvitt > 0 do
	console.print_numbers(szamok, math.max(1, width - round + 1))

	local reszeredmeny = tovabbvitt + oszlop_osszeado(szamok)
	local szamjegy
	tovabbvitt, szamjegy = egyes_levago(reszeredmeny)

	table.insert(vegeredmeny, 1, szamjegy)

	console.print_step(vegeredmeny, width, reszeredmeny, szamjegy, tovabbvitt)

	round = round + 1

	if step_by_step and (maradt_e_szamjegy(szamok) or tovabbvitt > 0) then
		step_by_step = console.wait_for_next()
	end
end

if #vegeredmeny == 0 then
	table.insert(vegeredmeny, 0)
end

console.print_final(eredeti_szamok, vegeredmeny, width)
