// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxWebAppSiteConfigAutoHealSettingAction({
  /// The predefined action to be taken to an Auto Heal trigger.
  required final pulumi.Input<String> actionType,

  /// The minimum amount of time in `hh:mm:ss` the Linux Web App must have been running before the defined action will be run in the event of a trigger.
  required final pulumi.Input<String> minimumProcessExecutionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'minimumProcessExecutionTime': minimumProcessExecutionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      minimumProcessExecutionTime: pulumi.decodeInput(
        map['minimumProcessExecutionTime'],
        pulumi.decodeString,
      ),
    );
  }
}
