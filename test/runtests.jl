using SaturnCoefficients
using Test
using LinearAlgebra

@testset "Saturn.jl" begin
    X = [1.0 2.0; 3.0 4.0; 5.0 6.0; 7.0 8.0]
    Y = [1.1 1.9; 2.9 4.1; 5.2 5.8; 6.8 8.2]

    X_std0 = standard_scaler(X)
    @test size(X_std0) == size(X)
    @test isapprox(sum(X_std0, dims=1), [0.0 0.0]; atol=1e-12)

    X_std1 = standardize_ddof1(X)
    @test size(X_std1) == size(X)
    @test isapprox(sum(X_std1, dims=1), [0.0 0.0]; atol=1e-12)

    D = pairwise_euclidean(X)
    @test size(D) == (4, 4)
    @test issymmetric(D)
    @test all(iszero, diag(D))

    @test isapprox(AdjustedRV(X, X; version="Maye"), 1.0; atol=1e-12)
    @test isapprox(AdjustedRV(X, X; version="Ghaziri"), 1.0; atol=1e-12)
    @test isfinite(AdjustedRV(X, Y; version="Maye"))
    @test isfinite(AdjustedRV(X, Y; version="Ghaziri"))
    @test_throws ArgumentError AdjustedRV(X, Y; version="InvalidVersion")

    @test isapprox(SaturnCoefficient(X, X), 1.0; atol=1e-12)
    sc = SaturnCoefficient(X, Y)
    @test isfinite(sc)
    @test -1.0 <= sc <= 1.0
end
