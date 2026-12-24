// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies additional settings to be applied when patch mode AutomaticByPlatform
/// is selected in Windows patch settings.
class const WindowsVMGuestPatchAutomaticByPlatformSettingsResponse({
  /// Enables customer to schedule patching without accidental upgrades
  final pulumi.Input<bool?>? bypassPlatformSafetyChecksOnUserSchedule,

  /// Specifies the reboot setting for all AutomaticByPlatform patch installation
  /// operations.
  final pulumi.Input<String?>? rebootSetting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bypassPlatformSafetyChecksOnUserSchedule':
          ?bypassPlatformSafetyChecksOnUserSchedule,
      'rebootSetting': ?rebootSetting,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bypassPlatformSafetyChecksOnUserSchedule: pulumi.decodeOptionalInput(
        map['bypassPlatformSafetyChecksOnUserSchedule'],
        pulumi.decodeBool,
      ),
      rebootSetting: pulumi.decodeOptionalInput(
        map['rebootSetting'],
        pulumi.decodeString,
      ),
    );
  }
}
