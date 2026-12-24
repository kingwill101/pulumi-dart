import 'package:pulumi/pulumi.dart' as pulumi;

enum DevicePolicyAllowedDeviceManagementLevelsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  managementUnspecified("MANAGEMENT_UNSPECIFIED"),
  none("NONE"),
  basic("BASIC"),
  complete("COMPLETE");

  static DevicePolicyAllowedDeviceManagementLevelsItem fromValue(
    String value,
  ) => switch (value) {
    "MANAGEMENT_UNSPECIFIED" => .managementUnspecified,
    "NONE" => .none,
    "BASIC" => .basic,
    "COMPLETE" => .complete,
    _ => throw ArgumentError(
      'Unknown DevicePolicyAllowedDeviceManagementLevelsItem value: $value',
    ),
  };
}
