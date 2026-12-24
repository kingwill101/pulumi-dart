import 'package:pulumi/pulumi.dart' as pulumi;

/// A code that correspond to one type of user-facing message.
enum InstanceMessageCode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  codeUnspecified("CODE_UNSPECIFIED"),
  zoneDistributionUnbalanced("ZONE_DISTRIBUTION_UNBALANCED");

  static InstanceMessageCode fromValue(String value) => switch (value) {
    "CODE_UNSPECIFIED" => .codeUnspecified,
    "ZONE_DISTRIBUTION_UNBALANCED" => .zoneDistributionUnbalanced,
    _ => throw ArgumentError('Unknown InstanceMessageCode value: $value'),
  };
}
