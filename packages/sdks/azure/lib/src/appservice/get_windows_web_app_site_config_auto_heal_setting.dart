// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_site_config_auto_heal_setting_action.dart';
import 'get_windows_web_app_site_config_auto_heal_setting_trigger.dart';

class const GetWindowsWebAppSiteConfigAutoHealSetting({
  /// A `action` block as defined above.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingAction>
  >
  actions,

  /// A `trigger` block as defined below.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingTrigger>
  >
  triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSettingAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggers':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSettingTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingTrigger,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingAction.fromMap,
        ),
      ),
      triggers: pulumi.decodeInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingTrigger.fromMap,
        ),
      ),
    );
  }
}
