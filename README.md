# SaturnCoefficients.jl

Julia implementation of the **Saturn Coefficient** and the **Adjusted RV Coefficient** (`Maye` and `Ghaziri` variants) for comparing data matrices.

## Installation

```julia
using Pkg
Pkg.add("SaturnCoefficients")
```

## Usage

```julia
using SaturnCoefficients

X = randn(100, 20)
Y = randn(100, 2)

# Saturn Coefficient
score = SaturnCoefficient(X, Y)

# Adjusted RV Coefficient
rv_maye = AdjustedRV(X, Y; version="Maye")
rv_ghaziri = AdjustedRV(X, Y; version="Ghaziri")
```

## Benchmarks

Benchmark scripts, datasets, and comparisons against the Python `saturnscore` implementation are available in [ninjablu-dev/saturn-stage](https://github.com/ninjablu-dev/saturn-stage).

## Contact

Francesco Mandunzio — `f.mandunzio@campus.unimib.it`

## License

See [LICENSE](LICENSE) for details.
