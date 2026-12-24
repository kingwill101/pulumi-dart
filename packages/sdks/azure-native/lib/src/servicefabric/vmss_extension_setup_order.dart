import 'package:pulumi/pulumi.dart' as pulumi;

/// Vm extension setup order.
enum VmssExtensionSetupOrder(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueBeforeSFRuntime("BeforeSFRuntime");

  static VmssExtensionSetupOrder fromValue(String value) => switch (value) {
    "BeforeSFRuntime" => .valueBeforeSFRuntime,
    _ => throw ArgumentError('Unknown VmssExtensionSetupOrder value: $value'),
  };
}
