import 'package:pulumi/pulumi.dart' as pulumi;

/// The service level of the file system
enum ServiceLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valuePremium("Premium"),
  valueUltra("Ultra"),
  valueStandardZRS("StandardZRS");

  static ServiceLevel fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Premium" => .valuePremium,
    "Ultra" => .valueUltra,
    "StandardZRS" => .valueStandardZRS,
    _ => throw ArgumentError('Unknown ServiceLevel value: $value'),
  };
}
