import user_io as console


# Ez a lényeg: 10-zel osztunk
def egyes_levago(szam):

    # egészosztás eredménye, pl. 14 // 10 -> 1
    tizesek = szam // 10

    # maradékos osztás (egészosztás maradéka), pl. 14 % 10 -> 4
    egyesek = szam % 10

    # külön visszadjuk a tízeseket (eredmény) és az egyeseket (maradék)
    return tizesek, egyesek


def oszlop_osszeado(szam_lista: list[int]):
    eredmeny = 0
    uj_szam_lista: list[int] = []

    for szam in szam_lista:
        tizesek, egyesek = egyes_levago(szam)

        # összeadjuk az egyeseket
        eredmeny = eredmeny + egyesek

        uj_szam_lista.append(tizesek)

    return eredmeny, uj_szam_lista


def maradt_e_szamjegy(szam_lista: list[int]) -> bool:
    for szam in szam_lista:
        if szam > 0:
            return True

    return False


def main():
    szamok = console.read_numbers([312, 514, 298])
    maradek_szamok = szamok
    vegeredmeny = []
    tovabbvitt = 0

    szelesseg = console.get_width(szamok)
    oszlop_szelesseg = szelesseg

    console.print_start(szamok)
    lepesenkent = console.wait_for_next()

    while maradt_e_szamjegy(maradek_szamok) or tovabbvitt > 0:
        console.print_numbers(maradek_szamok, oszlop_szelesseg)

        oszlop_osszeg, maradek_szamok = oszlop_osszeado(maradek_szamok)
        reszeredmeny = oszlop_osszeg + tovabbvitt
        tovabbvitt, szamjegy = egyes_levago(reszeredmeny)
        vegeredmeny.insert(0, szamjegy)

        console.print_step(vegeredmeny, szelesseg, reszeredmeny, szamjegy, tovabbvitt)
        oszlop_szelesseg = max(1, oszlop_szelesseg - 1)

        if lepesenkent and (maradt_e_szamjegy(maradek_szamok) or tovabbvitt > 0):
            lepesenkent = console.wait_for_next()

    if not vegeredmeny:
        vegeredmeny.append(0)

    console.print_final(szamok, vegeredmeny, szelesseg)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\nMegszakítottad a programot.")
        raise SystemExit(130)
