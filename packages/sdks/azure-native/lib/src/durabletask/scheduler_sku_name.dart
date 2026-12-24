import 'package:pulumi/pulumi.dart' as pulumi;

/// The name of the SKU
enum SchedulerSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dedicated("Dedicated"),
  consumption("Consumption");

  static SchedulerSkuName fromValue(String value) => switch (value) {
    "Dedicated" => .dedicated,
    "Consumption" => .consumption,
    _ => throw ArgumentError('Unknown SchedulerSkuName value: $value'),
  };
}
