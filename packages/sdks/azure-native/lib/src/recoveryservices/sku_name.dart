import 'package:pulumi/pulumi.dart' as pulumi;

/// Name of SKU is RS0 (Recovery Services 0th version) and the tier is standard tier. They do not have affect on backend storage redundancy or any other vault settings. To manage storage redundancy, use the backupstorageconfig
enum SkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueStandard("Standard"),
  valueRS0("RS0");

  static SkuName fromValue(String value) => switch (value) {
    "Standard" => .valueStandard,
    "RS0" => .valueRS0,
    _ => throw ArgumentError('Unknown SkuName value: $value'),
  };
}
