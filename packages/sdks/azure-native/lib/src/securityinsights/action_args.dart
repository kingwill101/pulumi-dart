// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securityinsights_action_args_doc}
/// The set of arguments for Action.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_action_args_doc}
class const ActionArgs({
  /// Action ID
  final pulumi.Input<String?>? actionId,

  /// Logic App Resource Id, /subscriptions/{my-subscription}/resourceGroups/{my-resource-group}/providers/Microsoft.Logic/workflows/{my-workflow-id}.
  required final pulumi.Input<String> logicAppResourceId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Alert rule ID
  required final pulumi.Input<String> ruleId,

  /// Logic App Callback URL for this specific workflow.
  required final pulumi.Input<String> triggerUri,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionId': ?actionId,
      'logicAppResourceId': logicAppResourceId,
      'resourceGroupName': resourceGroupName,
      'ruleId': ruleId,
      'triggerUri': triggerUri,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionId: pulumi.decodeOptionalInput(
        map['actionId'],
        pulumi.decodeString,
      ),
      logicAppResourceId: pulumi.decodeInput(
        map['logicAppResourceId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      triggerUri: pulumi.decodeInput(map['triggerUri'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
