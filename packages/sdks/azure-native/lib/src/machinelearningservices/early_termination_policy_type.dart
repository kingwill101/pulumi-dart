import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Name of policy configuration
enum EarlyTerminationPolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bandit("Bandit"),
  medianStopping("MedianStopping"),
  truncationSelection("TruncationSelection");

  static EarlyTerminationPolicyType fromValue(String value) => switch (value) {
    "Bandit" => .bandit,
    "MedianStopping" => .medianStopping,
    "TruncationSelection" => .truncationSelection,
    _ => throw ArgumentError(
      'Unknown EarlyTerminationPolicyType value: $value',
    ),
  };
}
