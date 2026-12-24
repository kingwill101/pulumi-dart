// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alertsmanagement_get_action_rule_by_name_args_doc}
/// Arguments for getActionRuleByName.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_get_action_rule_by_name_args_doc}
class const GetActionRuleByNameArgs({
  /// The name of action rule that needs to be fetched
  required final pulumi.Input<String> actionRuleName,

  /// Resource group name where the resource is created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionRuleName': actionRuleName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionRuleName: pulumi.decodeInput(
        map['actionRuleName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
