-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, straightLinearKTreeIsResistanceSequence,
    straightLinearKTree, D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance.claim,
    D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance.IsResistanceSequence,
    D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance.graph] using
    D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance.result
