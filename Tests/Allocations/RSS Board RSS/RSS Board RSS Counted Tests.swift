#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import RSS_Board_RSS
    import Testing

    extension Allocations {
        @Test
        func `GUID validated as a permalink`() {
            Self.record("RSSBoard.RSS.GUID.init(_:isPermaLink:)", expected: 12) {
                Benchmark.consume(try? RSSBoard.RSS.GUID("https://a.example/1", isPermaLink: true))
            }
        }
    }
#endif
