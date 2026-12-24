import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets a value indicating whether to enable processor compatibility mode for live migration of VMs.
enum LimitCpuForMigration(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFalse("false"),
  valueTrue("true");

  static LimitCpuForMigration fromValue(String value) => switch (value) {
    "false" => .valueFalse,
    "true" => .valueTrue,
    _ => throw ArgumentError('Unknown LimitCpuForMigration value: $value'),
  };
}
