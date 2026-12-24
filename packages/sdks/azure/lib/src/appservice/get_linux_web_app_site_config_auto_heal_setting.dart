// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_linux_web_app_site_config_auto_heal_setting_action.dart';
import 'get_linux_web_app_site_config_auto_heal_setting_trigger.dart';

class const GetLinuxWebAppSiteConfigAutoHealSetting({
  /// A `action` block as defined above.
  required final pulumi.Input<
    List<GetLinuxWebAppSiteConfigAutoHealSettingAction>
  >
  actions,

  /// A `trigger` block as defined below.
  required final pulumi.Input<
    List<GetLinuxWebAppSiteConfigAutoHealSettingTrigger>
  >
  triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigAutoHealSettingAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSettingAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'triggers':
          pulumi.Input.mapInputValue<
            List<GetLinuxWebAppSiteConfigAutoHealSettingTrigger>,
            List<Map<String, dynamic>>
          >(
            triggers,
            (value) =>
                pulumi.Input.encodeList<
                  GetLinuxWebAppSiteConfigAutoHealSettingTrigger,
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
          GetLinuxWebAppSiteConfigAutoHealSettingAction.fromMap,
        ),
      ),
      triggers: pulumi.decodeInput(
        map['triggers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLinuxWebAppSiteConfigAutoHealSettingTrigger.fromMap,
        ),
      ),
    );
  }
}
