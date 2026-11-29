"""Square root, F/026-029 (15 January 1836): a first decoding, checked against the
recorded "Figs on Div axis" and the root's cages n, n-1, n-2.

EXPLORATORY. The sequence of operations below is this project's reading of each
band's words ("Suffer Subtraction of 1 / of 3", "Carriage prevented", "Return the
Divisor", "Step up Dividend", "Subtract 03 / 001", "Receive Addition of ..."), made
after the recorded numbers had been seen. It is not a chart-driven run like
scripts/f_div.py: the words were read by hand into OPS. It uses the same two
primitives as division: a figure subtracted or added cage by cage, with or without
carriage, at a cage offset; and a step one cage up.

  python3 scripts/f_sqrt_check.py
"""

CAGES = 6


def figs(s):
    return [int(c) for c in reversed(s.rjust(CAGES, "0"))]


def show(w):
    return "".join(map(str, reversed(w)))


def apply(w, num, sign, carriage):
    """num (a string of figures, placed with its lowest figure at cage 0) added (+1) or
    subtracted (-1) cage by cage; with carriage, borrows/carries pass up; without, not."""
    w = list(w)
    b = figs(num)
    for c in range(CAGES):
        w[c] = w[c] + sign * b[c]
    if carriage:
        for c in range(CAGES - 1):
            while w[c] < 0:
                w[c] += 10
                w[c + 1] -= 1
            while w[c] > 9:
                w[c] -= 10
                w[c + 1] += 1
    return [x % 10 for x in w]


def step(w):
    return [0] + w[:-1]


# (sheet, band, operation, number as aligned on the Div axis, carriage, recorded "Figs on Div axis")
OPS = [
    ("start", "", "radicand, as first written", None, None, "040601"),
    ("F/026", "1", "(the first band receives 1 on P; Div axis written)", None, None, "040601"),
    ("F/026", "2", "subtract 1 (×10000)", "010000", True, "030601"),
    ("F/026", "3", "subtract 3 (×10000)", "030000", True, "000601"),
    ("F/027", "1", "subtract 5, carriage prevented (overshoots)", "050000", False, "050601"),
    ("F/027", "2", "return the divisor, carriage prevented", "050000", False, "000601"),
    ("F/027", "3", "step up the dividend", "step", None, "006010"),   # transcribed "00b010" [?000010]; re-read on the image: 006010
    ("F/028", "1", "subtract 41 (×1000), carriage prevented (overshoots)", "041000", False, "065010"),
    ("F/028", "2", "return the divisor, carriage prevented", "041000", False, "006010"),
    ("F/028", "3", "step up the dividend", "step", None, "060100"),
    ("F/029", "1", "subtract 401 (×100)", "040100", True, "020000"),
    ("F/029", "2", "subtract 403 (×100), carriage prevented (overshoots)", "040300", False, "080700"),
    ("F/029", "3", "return the divisor, carriage prevented", "040300", False, "020000"),
]

ROOT = {("F/026", "3"): "001", ("F/027", "3"): "020", ("F/028", "3"): "200", ("F/029", "2"): "201"}

if __name__ == "__main__":
    w = figs("40601")
    ok = n = 0
    print("| Sheet | Band | Operation (read from the words) | Div axis (run) | Recorded |")
    print("|---|---|---|---|---|")
    for sheet, band, what, num, carriage, rec in OPS:
        if num == "step":
            w = step(w)
        elif num:
            w = apply(w, num, -1 if "subtract" in what else +1, carriage)
        got = show(w)
        if sheet != "start" and not what.startswith("("):     # the starting value is not a test
            n += 1
            ok += got == rec
        print(f"| {sheet} | {band} | {what} | {got} | {rec}{' ✓' if got == rec else ' ✗'} |")
    print("\nThe first two rows are the starting value, not tests. F/027 band 3 was transcribed \"00b010\" "
          "(reader's suggestion: 000010); re-read on the image after the result (216/296, full resolution) it is 006010: the third figure is Babbage's 6, with the tall "
          "stroke his 6s have elsewhere on these sheets.")
    print(f"\n{ok} of {n} scored working states agree (the two starting rows excluded); three subtractions overshoot "
          "(5, 41, 403), each done with carriage prevented and then returned.")
    print(f"\n(Agreement above, {ok} of {n}) Root cages n, n−1, n−2 recorded at the end: 2, 0, 1 (F/029 bands 2–3).")
