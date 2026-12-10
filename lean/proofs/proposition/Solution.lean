-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.SignallingGameValueEquality

open D5.S3.Quantum.Information.SignallingGameValueEquality
  (claim classicalValues deterministicBox winProb)
open D5.S3.TotalVariation.Equality.FiberwiseEqualDistanceLift (labelKernel)

theorem wishpool_solution : wishpool_target_prop := by
  first
  | exact D5.S3.Quantum.Information.SignallingGameValueEquality.result
  | simpa only [wishpool_target_prop, claim, UniformSignallingGame.classicalValues,
      classicalValues, UniformSignallingGame.winProb, winProb,
      UniformSignallingGame.deterministicBox, deterministicBox,
      UniformSignallingGame.answerIndicator, labelKernel, eq_comm] using
      D5.S3.Quantum.Information.SignallingGameValueEquality.result
