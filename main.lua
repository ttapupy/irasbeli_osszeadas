print("Press start")

Szamok = { 451, 866, 355 }
Vegeredmeny = {}
Tovabbvitt = 0

-- ezek csak a printeléshez kellenek
Kor = 1
Szelesseg = #tostring(math.max(table.unpack(Szamok))) + 1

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

		-- ez csak a formázáshoz kell
		local elotag = "  "
		if sorszam == #szam_lista then
			elotag = "+ "
		end

		print(elotag .. string.format("%" .. (Szelesseg - Kor + 1) .. "d", szam))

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

while maradt_e_szamjegy(Szamok) or Tovabbvitt > 0 do
	local reszeredmeny = Tovabbvitt + oszlop_osszeado(Szamok)
	local szamjegy
	Tovabbvitt, szamjegy = egyes_levago(reszeredmeny)

	table.insert(Vegeredmeny, 1, szamjegy)

	print(string.rep("-", Szelesseg + 2))
	print("  " .. string.format("%" .. Szelesseg .. "s", table.concat(Vegeredmeny)))
	print("Oszlop összege (ha volt áthozott, azzal együtt): " .. reszeredmeny)
	print("Leírtuk: " .. szamjegy)
	print("Továbbvisszük: " .. Tovabbvitt)
	print()

	Kor = Kor + 1
end
