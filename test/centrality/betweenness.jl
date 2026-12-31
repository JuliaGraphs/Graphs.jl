@testset "Betweenness" begin
    rng = StableRNG(1)
    # self loops
    s1 = GenericGraph(SimpleGraph(Edge.([(1, 2), (2, 3), (3, 3)])))
    s2 = GenericDiGraph(SimpleDiGraph(Edge.([(1, 2), (2, 3), (3, 3)])))

    g3 = GenericGraph(path_graph(5))

    gint = loadgraph(joinpath(testdir, "testdata", "graph-50-500.jgz"), "graph-50-500")

    c = vec(readdlm(joinpath(testdir, "testdata", "graph-50-500-bc.txt"), ','))
    for g in test_generic_graphs(gint)
        z = @inferred(betweenness_centrality(g))
        @test map(Float32, z) == map(Float32, c)

        y = @inferred(betweenness_centrality(g, endpoints=true, normalize=false))
        @test round.(y[1:3], digits=4) ==
            round.([122.10760591498584, 159.0072453120582, 176.39547945994505], digits=4)

        x = @inferred(betweenness_centrality(g, 3, rng=rng))
        x2 = @inferred(betweenness_centrality(g, collect(1:20)))

        @test length(x) == 50
        @test length(x2) == 50
    end

    @test @inferred(betweenness_centrality(s1)) == [0, 1, 0]
    @test @inferred(betweenness_centrality(s2)) == [0, 0.5, 0]

    g = GenericGraph(path_graph(2))
    z = @inferred(betweenness_centrality(g; normalize=true))
    @test z[1] == z[2] == 0.0
    z2 = @inferred(betweenness_centrality(g, vertices(g)))
    z3 = @inferred(betweenness_centrality(g, collect(vertices(g))))
    @test z == z2 == z3

    z = @inferred(betweenness_centrality(g3; normalize=false))
    @test z[1] == z[5] == 0.0

    @testset "Unreachable endpoints" begin
        g = SimpleGraph(3)
        add_edge!(g, 1, 2)
        @test betweenness_centrality(g; normalize=false, endpoints=true) == [1.0, 1.0, 0.0]

        d = path_digraph(2)
        @test betweenness_centrality(d; normalize=false, endpoints=true) == [1.0, 1.0]
    end

    # Weighted Graph tests
    g = GenericGraph(SimpleGraph(Edge.([(1, 2), (2, 3), (2, 5), (3, 4), (4, 5), (5, 6)])))

    distmx = [
        0.0 2.0 0.0 0.0 0.0 0.0
        2.0 0.0 4.2 0.0 1.2 0.0
        0.0 4.2 0.0 5.5 0.0 0.0
        0.0 0.0 5.5 0.0 0.9 0.0
        0.0 1.2 0.0 0.9 0.0 0.6
        0.0 0.0 0.0 0.0 0.6 0.0
    ]

    @test isapprox(
        betweenness_centrality(g, vertices(g), distmx; normalize=false),
        [0.0, 6.0, 0.0, 0.0, 6.0, 0.0],
    )
    @test isapprox(
        betweenness_centrality(g, vertices(g), distmx; normalize=false, endpoints=true),
        [5.0, 11.0, 5.0, 5.0, 11.0, 5.0],
    )
    @test isapprox(
        betweenness_centrality(g, vertices(g), distmx; normalize=true),
        [0.0, 0.6000000000000001, 0.0, 0.0, 0.6000000000000001, 0.0],
    )
    @test isapprox(
        betweenness_centrality(g, vertices(g), distmx; normalize=true, endpoints=true),
        [0.5, 1.1, 0.5, 0.5, 1.1, 0.5],
    )

    adjmx2 = [0 1 0; 1 0 1; 1 1 0] # digraph
    a2 = SimpleDiGraph(adjmx2)
    for g in test_generic_graphs(a2)
        distmx2 = [Inf 2.0 Inf; 3.2 Inf 4.2; 5.5 6.1 Inf]
        c2 = [0.24390243902439027, 0.27027027027027023, 0.1724137931034483]
        @test isapprox(
            betweenness_centrality(g, vertices(g), distmx2; normalize=false),
            [0.0, 1.0, 0.0],
        )
        @test isapprox(
            betweenness_centrality(
                g, vertices(g), distmx2; normalize=false, endpoints=true
            ),
            [4.0, 5.0, 4.0],
        )
        @test isapprox(
            betweenness_centrality(g, vertices(g), distmx2; normalize=true), [0.0, 0.5, 0.0]
        )
        @test isapprox(
            betweenness_centrality(g, vertices(g), distmx2; normalize=true, endpoints=true),
            [2.0, 2.5, 2.0],
        )
    end
    # test #1405 / #1406
    g = GenericGraph(grid([50, 50]))
    z = betweenness_centrality(g; normalize=false)
    @test maximum(z) < nv(g) * (nv(g) - 1)
end
