// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_site_config_auto_heal_setting_action.dart';
import 'windows_web_app_slot_site_config_auto_heal_setting_trigger.dart';

class const WindowsWebAppSlotSiteConfigAutoHealSetting({
  /// A `action` block as defined above.
  required final pulumi.Input<WindowsWebAppSlotSiteConfigAutoHealSettingAction>
  action,

  /// A `trigger` block as defined below.
  required final pulumi.Input<WindowsWebAppSlotSiteConfigAutoHealSettingTrigger>
  trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            WindowsWebAppSlotSiteConfigAutoHealSettingAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'trigger':
          pulumi.Input.mapInputValue<
            WindowsWebAppSlotSiteConfigAutoHealSettingTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        WindowsWebAppSlotSiteConfigAutoHealSettingAction.fromMap,
      ),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        WindowsWebAppSlotSiteConfigAutoHealSettingTrigger.fromMap,
      ),
    );
  }
}
