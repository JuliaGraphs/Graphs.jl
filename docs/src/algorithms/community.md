# Community structures

_Graphs.jl_ contains several algorithms to detect and analyze [community structures](https://en.wikipedia.org/wiki/Community_structure).

## Index

```@index
Pages = ["community.md"]
```

## Full docs

```@autodocs
Modules = [Graphs]
Pages = [
    "community/assortativity.jl",
    "community/clique_percolation.jl",
    "community/cliques.jl",
    "community/clustering.jl",
    "community/core-periphery.jl",
    "community/label_propagation.jl",
    "community/louvain.jl",
    "community/ecg.jl",
    "community/modularity.jl",
    "community/rich_club.jl",
]

```

## External implementations

The following algorithms are declared in Graphs.jl for discoverability but are implemented by the optional IGraphs.jl backend:

```@docs
Graphs.community_leiden
Graphs.modularity_matrix
```
