import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the edition of the license. The values are either Standard or Datacenter.
enum LicenseEdition(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueDatacenter("Datacenter");

  static LicenseEdition fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "Datacenter" => .valueDatacenter,
    _ => throw ArgumentError('Unknown LicenseEdition value: $value'),
  };
}
