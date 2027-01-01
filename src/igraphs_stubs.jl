"""
    community_leiden(g::AbstractGraph; resolution=1.0, beta=0.01)

Find communities in an undirected graph using the Leiden algorithm.

This algorithm is not implemented natively in Graphs.jl. Load `IGraphs.jl`
and call `IGraphs.community_leiden(g; resolution, beta)`.
"""
function community_leiden(g::AbstractGraph; kwargs...)
    error(
        "community_leiden is not implemented natively in Graphs.jl. Load IGraphs.jl and call IGraphs.community_leiden(g; kwargs...).",
    )
end

"""
    modularity_matrix(g::AbstractGraph; resolution=1.0, weights=nothing)

Calculate the modularity matrix of an undirected graph.

This algorithm is not implemented natively in Graphs.jl. The current IGraphs.jl
backend supports undirected graphs for this function. Load `IGraphs.jl`
and call `IGraphs.modularity_matrix(g; resolution, weights)`.
"""
function modularity_matrix(g::AbstractGraph; kwargs...)
    error(
        "modularity_matrix is not implemented natively in Graphs.jl. Load IGraphs.jl and call IGraphs.modularity_matrix(g; kwargs...).",
    )
end
