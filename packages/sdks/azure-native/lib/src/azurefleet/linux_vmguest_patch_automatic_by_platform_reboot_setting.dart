import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the reboot setting for all AutomaticByPlatform patch installation
/// operations.
enum LinuxVMGuestPatchAutomaticByPlatformRebootSetting(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  ifRequired("IfRequired"),
  never_("Never"),
  always("Always");

  static LinuxVMGuestPatchAutomaticByPlatformRebootSetting fromValue(
    String value,
  ) => switch (value) {
    "Unknown" => .unknown,
    "IfRequired" => .ifRequired,
    "Never" => .never_,
    "Always" => .always,
    _ => throw ArgumentError(
      'Unknown LinuxVMGuestPatchAutomaticByPlatformRebootSetting value: $value',
    ),
  };
}
