// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The logic app action that should be triggered. To learn more about Microsoft Defender for Cloud's Workflow Automation capabilities, visit https://aka.ms/ASCWorkflowAutomationLearnMore
class const AutomationActionLogicAppResponse({
  /// Enum. Indicates the action type.
  /// Expected value is 'LogicApp'.
  required final pulumi.Input<String> actionType,

  /// The triggered Logic App Azure Resource ID. This can also reside on other subscriptions, given that you have permissions to trigger the Logic App
  final pulumi.Input<String?>? logicAppResourceId,

  /// The Logic App trigger URI endpoint (it will not be included in any response).
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionType': actionType,
      'logicAppResourceId': ?logicAppResourceId,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      logicAppResourceId: pulumi.decodeOptionalInput(
        map['logicAppResourceId'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
