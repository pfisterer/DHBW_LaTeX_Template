"""Kleines Beispielskript, das im Anhang mit \lstinputlisting eingebunden wird."""


def ggt(a: int, b: int) -> int:
    """Größter gemeinsamer Teiler nach dem euklidischen Algorithmus."""
    while b != 0:
        a, b = b, a % b
    return a


if __name__ == "__main__":
    print(ggt(1071, 462))  # Ausgabe: 21
