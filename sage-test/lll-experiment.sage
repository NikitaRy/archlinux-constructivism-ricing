B = matrix(ZZ, [
    [105, 821],
    [37, 289]
])

L = B.LLL()

print("Original basis:")
print(B)

print("Reduced basis:")
print(L)

print("Determinant:", B.det())
