import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the azure PAAS SQL instance type.
enum AzureSqlInstanceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  automatic("Automatic"),
  singleInstance("SingleInstance"),
  instancePools("InstancePools");

  static AzureSqlInstanceType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "Automatic" => .automatic,
    "SingleInstance" => .singleInstance,
    "InstancePools" => .instancePools,
    _ => throw ArgumentError('Unknown AzureSqlInstanceType value: $value'),
  };
}
