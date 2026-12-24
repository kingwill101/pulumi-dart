// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_site_config_auto_heal_setting_action_custom_action.dart';

class const WindowsWebAppSiteConfigAutoHealSettingAction({
  /// Predefined action to be taken to an Auto Heal trigger. Possible values include: `Recycle`, `LogEvent`, and `CustomAction`.
  required final pulumi.Input<String> actionType,

  /// A `customAction` block as defined below.
  final pulumi.Input<WindowsWebAppSiteConfigAutoHealSettingActionCustomAction?>?
  customAction,

  /// The minimum amount of time in `hh:mm:ss` the Windows Web App must have been running before the defined action will be run in the event of a trigger.
  final pulumi.Input<String?>? minimumProcessExecutionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'customAction':
          ?pulumi.Input.mapOptionalInputValue<
            WindowsWebAppSiteConfigAutoHealSettingActionCustomAction,
            Map<String, dynamic>
          >(customAction, (value) => value.toMap()),
      'minimumProcessExecutionTime': ?minimumProcessExecutionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      customAction: pulumi.decodeOptionalObjectInput(
        map['customAction'],
        WindowsWebAppSiteConfigAutoHealSettingActionCustomAction.fromMap,
      ),
      minimumProcessExecutionTime: pulumi.decodeOptionalInput(
        map['minimumProcessExecutionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
