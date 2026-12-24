// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_site_config_auto_heal_setting_action_custom_action.dart';

class const GetWindowsWebAppSiteConfigAutoHealSettingAction({
  /// The predefined action to be taken to an Auto Heal trigger.
  required final pulumi.Input<String> actionType,

  /// A `customAction` block as defined below.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigAutoHealSettingActionCustomAction>
  >
  customActions,

  /// The minimum amount of time in `hh:mm:ss` the Windows Web App must have been running before the defined action will be run in the event of a trigger.
  required final pulumi.Input<String> minimumProcessExecutionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'customActions':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigAutoHealSettingActionCustomAction>,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigAutoHealSettingActionCustomAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'minimumProcessExecutionTime': minimumProcessExecutionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      customActions: pulumi.decodeInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigAutoHealSettingActionCustomAction.fromMap,
        ),
      ),
      minimumProcessExecutionTime: pulumi.decodeInput(
        map['minimumProcessExecutionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
