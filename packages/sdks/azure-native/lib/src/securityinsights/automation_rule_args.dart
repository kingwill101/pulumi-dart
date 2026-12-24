import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_add_incident_task_action.dart';
import 'automation_rule_modify_properties_action.dart';
import 'automation_rule_run_playbook_action.dart';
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
  /// Typed view of [actions].
  pulumi.Output<List<AutomationRuleArgsActionsUnion>> get actionsValue =>
      actions.toOutput().apply<List<AutomationRuleArgsActionsUnion>>(
        (items) => pulumi.decodeList<AutomationRuleArgsActionsUnion>(
          items,
          AutomationRuleArgsActionsUnion.fromValue,
        ),
      );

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

/// Typed variants selected by the 'actionType' wire property.
sealed class AutomationRuleArgsActionsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AutomationRuleArgsActionsUnion item => item,
    AutomationRuleAddIncidentTaskAction item =>
      AutomationRuleArgsActionsUnionAsAutomationRuleAddIncidentTaskAction(item),
    AutomationRuleModifyPropertiesAction item =>
      AutomationRuleArgsActionsUnionAsAutomationRuleModifyPropertiesAction(
        item,
      ),
    AutomationRuleRunPlaybookAction item =>
      AutomationRuleArgsActionsUnionAsAutomationRuleRunPlaybookAction(item),
    Map map => pulumi.decodeObject(map, AutomationRuleArgsActionsUnion.fromMap),
    _ => throw FormatException('Invalid AutomationRuleArgsActionsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['actionType']) {
    'AddIncidentTask' =>
      AutomationRuleArgsActionsUnionAsAutomationRuleAddIncidentTaskAction(
        AutomationRuleAddIncidentTaskAction.fromMap(map),
      ),
    'ModifyProperties' =>
      AutomationRuleArgsActionsUnionAsAutomationRuleModifyPropertiesAction(
        AutomationRuleModifyPropertiesAction.fromMap(map),
      ),
    'RunPlaybook' =>
      AutomationRuleArgsActionsUnionAsAutomationRuleRunPlaybookAction(
        AutomationRuleRunPlaybookAction.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AutomationRuleArgsActionsUnion discriminator',
    ),
  };
}

final class const AutomationRuleArgsActionsUnionAsAutomationRuleAddIncidentTaskAction(
  final AutomationRuleAddIncidentTaskAction value,
) extends AutomationRuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'AddIncidentTask',
    ...value.toMap(),
  };
}

final class const AutomationRuleArgsActionsUnionAsAutomationRuleModifyPropertiesAction(
  final AutomationRuleModifyPropertiesAction value,
) extends AutomationRuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'ModifyProperties',
    ...value.toMap(),
  };
}

final class const AutomationRuleArgsActionsUnionAsAutomationRuleRunPlaybookAction(
  final AutomationRuleRunPlaybookAction value,
) extends AutomationRuleArgsActionsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'actionType': 'RunPlaybook',
    ...value.toMap(),
  };
}
