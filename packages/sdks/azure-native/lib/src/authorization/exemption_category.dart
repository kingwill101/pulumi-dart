import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy exemption category. Possible values are Waiver and Mitigated.
enum ExemptionCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWaiver("Waiver"),
  valueMitigated("Mitigated");

  static ExemptionCategory fromValue(String value) => switch (value) {
    "Waiver" => .valueWaiver,
    "Mitigated" => .valueMitigated,
    _ => throw ArgumentError('Unknown ExemptionCategory value: $value'),
  };
}
