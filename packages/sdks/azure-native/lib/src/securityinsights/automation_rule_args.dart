// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_triggering_logic.dart';

/// {@template pulumi_securityinsights_automation_rule_args_doc}
/// The set of arguments for AutomationRule.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_automation_rule_args_doc}
class const AutomationRuleArgs({
  /// The actions to execute when the automation rule is triggered.
  required final pulumi.Input<List<dynamic>> actions,

  /// Automation rule ID
  final pulumi.Input<String?>? automationRuleId,

  /// The display name of the automation rule.
  required final pulumi.Input<String> displayName,

  /// The order of execution of the automation rule.
  required final pulumi.Input<int> order,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Describes automation rule triggering logic.
  required final pulumi.Input<AutomationRuleTriggeringLogic> triggeringLogic,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'automationRuleId': ?automationRuleId,
      'displayName': displayName,
      'order': order,
      'resourceGroupName': resourceGroupName,
      'triggeringLogic':
          pulumi.Input.mapInputValue<
            AutomationRuleTriggeringLogic,
            Map<String, dynamic>
          >(triggeringLogic, (value) => value.toMap()),
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      automationRuleId: pulumi.decodeOptionalInput(
        map['automationRuleId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggeringLogic: pulumi.decodeObjectInput(
        map['triggeringLogic'],
        AutomationRuleTriggeringLogic.fromMap,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
