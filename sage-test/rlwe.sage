q = 12289
n = 8

P = PolynomialRing(Zmod(q), 'x')
x = P.gen()

R = P.quotient(x**n + 1, 'a')

s = R.random_element()
a = R.random_element()

e = R(1 - x + x**3)
b = a*s + e

print(a)
print(b)
print(b - a*s)
