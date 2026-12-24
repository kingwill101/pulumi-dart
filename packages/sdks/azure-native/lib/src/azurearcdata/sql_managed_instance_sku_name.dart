import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU.
enum SqlManagedInstanceSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVCore("vCore");

  static SqlManagedInstanceSkuName fromValue(String value) => switch (value) {
    "vCore" => .valueVCore,
    _ => throw ArgumentError('Unknown SqlManagedInstanceSkuName value: $value'),
  };
}
