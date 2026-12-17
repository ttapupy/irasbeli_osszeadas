local console = {}

function console.read_numbers(default_numbers)
	while true do
		print("Adj meg egész számokat szóközzel elválasztva!")
		print("Alapértelmezett (csak enter): " .. table.concat(default_numbers, " "))

		local input = io.read()

		if input == nil or input:match("^%s*$") then
			return default_numbers
		end

		local numbers = {}
		local valid = true

		for token in input:gmatch("%S+") do
			local number = math.tointeger(tonumber(token))

			if number == nil or number < 0 then
				valid = false
				break
			end

			table.insert(numbers, number)
		end

		if valid then
			return numbers
		end

		print("Hiba: csak nemnegatív egész számokat adj meg!")
	end
end

function console.wait_for_next()
    print("Enter: következő lépés | Bármi más + Enter: futtatás végig")
    return io.read() == ""
end

function console.print_numbers(numbers, width)
    for index, number in ipairs(numbers) do
        local prefix = "  "

        if index == #numbers then
            prefix = "+ "
        end

        print(prefix .. string.format("%" .. width .. "d", number))
    end
end

function console.print_result(result, width)
    print(string.rep("-", width + 2))
    print("  " .. string.format("%" .. width .. "s", table.concat(result)))
end

function console.print_step(result, width, partial_result, digit, carry)
    console.print_result(result, width)

    print("Oszlop összege (ha volt áthozott, azzal együtt): " .. partial_result)
    print("Leírtuk: " .. digit)
    print("Továbbvisszük: " .. carry)
    print()
end

function console.print_final(numbers, result, width)
    print("Végeredmény:")

    console.print_numbers(numbers, width)
    console.print_result(result, width)
end

function console.get_width(numbers)
    return #tostring(math.max(table.unpack(numbers))) + 1
end

function console.print_start(numbers)
    print("Összeadandó számok: " .. table.concat(numbers, " + "))
end

return console
