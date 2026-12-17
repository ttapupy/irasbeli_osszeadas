def read_numbers(default_numbers: list[int]) -> list[int]:
    while True:
        print("Adj meg egész számokat szóközzel elválasztva!")
        print("Alapértelmezett (csak Enter):", *default_numbers)

        try:
            tokens = input().split()
        except EOFError:
            return default_numbers

        if not tokens:
            return default_numbers

        try:
            numbers = [int(token) for token in tokens]
        except ValueError:
            print("Hiba: csak nemnegatív egész számokat adj meg!")
            continue

        if all(number >= 0 for number in numbers):
            return numbers

        print("Hiba: csak nemnegatív egész számokat adj meg!")


def wait_for_next() -> bool:
    print("Enter: következő lépés | Bármi más + Enter: futtatás végig")
    try:
        return input() == ""
    except EOFError:
        return False


def print_numbers(numbers: list[int], width: int) -> None:
    for index, number in enumerate(numbers, start=1):
        prefix = "+ " if index == len(numbers) else "  "
        print(f"{prefix}{number:>{width}}")


def print_result(result: list[int], width: int) -> None:
    digits = "".join(str(digit) for digit in result)
    width = max(width, len(digits))
    print("-" * (width + 2))
    print(f"  {digits:>{width}}")


def print_step(
    result: list[int],
    width: int,
    partial_result: int,
    digit: int,
    carry: int,
) -> None:
    print_result(result, width)
    print(
        f"Utolsó oszlop összege (ha volt áthozott érték, azzal együtt): {partial_result}"
    )
    print(f"Leírtuk: {digit}")
    print(f"Továbbvisszük: {carry}")
    print()


def print_final(numbers: list[int], result: list[int], width: int) -> None:
    width = max(width, len(result))
    print("Végeredmény:")
    print_numbers(numbers, width)
    print_result(result, width)


def get_width(numbers: list[int]) -> int:
    return len(str(max(numbers))) + 1


def print_start(numbers: list[int]) -> None:
    print("Összeadandó számok:", " + ".join(str(number) for number in numbers))
