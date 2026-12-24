// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_slot_site_config_auto_heal_setting_action.dart';
import 'linux_web_app_slot_site_config_auto_heal_setting_trigger.dart';

class const LinuxWebAppSlotSiteConfigAutoHealSetting({
  /// A `action` block as defined above.
  final pulumi.Input<LinuxWebAppSlotSiteConfigAutoHealSettingAction?>? action,

  /// A `trigger` block as defined below.
  final pulumi.Input<LinuxWebAppSlotSiteConfigAutoHealSettingTrigger?>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotSiteConfigAutoHealSettingAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxWebAppSlotSiteConfigAutoHealSettingTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        LinuxWebAppSlotSiteConfigAutoHealSettingAction.fromMap,
      ),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        LinuxWebAppSlotSiteConfigAutoHealSettingTrigger.fromMap,
      ),
    );
  }
}
