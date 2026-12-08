-- trureturing-ref: b89bb4cfce96ac716857dc8d6ff588befbf65ffd
import Target
import D5.S3.Combinatorics.Permutation.PackingMaximumRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ D5.S3.Combinatorics.Permutation.PackingMaximumRefutation.claim
  exact D5.S3.Combinatorics.Permutation.PackingMaximumRefutation.result
