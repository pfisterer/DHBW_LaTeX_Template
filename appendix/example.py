"""Small example script that the appendix includes with \lstinputlisting."""


def gcd(a: int, b: int) -> int:
    """Greatest common divisor using the Euclidean algorithm."""
    while b != 0:
        a, b = b, a % b
    return a


if __name__ == "__main__":
    print(gcd(1071, 462))  # prints 21
