import 'package:pulumi/pulumi.dart' as pulumi;

enum ChildConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  deviceConfiguration("DeviceConfiguration"),
  additionalConfiguration("AdditionalConfiguration");

  static ChildConfigurationType fromValue(String value) => switch (value) {
    "DeviceConfiguration" => .deviceConfiguration,
    "AdditionalConfiguration" => .additionalConfiguration,
    _ => throw ArgumentError('Unknown ChildConfigurationType value: $value'),
  };
}
