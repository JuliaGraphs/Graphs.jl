@testset "IGraphs external algorithm stubs" begin
    g = path_graph(4)

    for f in (community_leiden, modularity_matrix)
        err = try
            f(g)
            nothing
        catch e
            e
        end
        @test err isa ErrorException
        @test err isa ErrorException && occursin("IGraphs.jl", sprint(showerror, err))
    end
end
