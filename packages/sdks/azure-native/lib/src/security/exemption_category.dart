import 'package:pulumi/pulumi.dart' as pulumi;

/// Exemption category of this assignment
enum ExemptionCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  waiver("waiver"),
  mitigated("mitigated");

  static ExemptionCategory fromValue(String value) => switch (value) {
    "waiver" => .waiver,
    "mitigated" => .mitigated,
    _ => throw ArgumentError('Unknown ExemptionCategory value: $value'),
  };
}
