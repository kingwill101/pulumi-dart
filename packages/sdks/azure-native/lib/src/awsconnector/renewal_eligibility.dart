import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum RenewalEligibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eLIGIBLE("ELIGIBLE"),
  iNELIGIBLE("INELIGIBLE");

  static RenewalEligibility fromValue(String value) => switch (value) {
    "ELIGIBLE" => .eLIGIBLE,
    "INELIGIBLE" => .iNELIGIBLE,
    _ => throw ArgumentError('Unknown RenewalEligibility value: $value'),
  };
}
