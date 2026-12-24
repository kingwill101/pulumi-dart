// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authomation_rule_action_incident.dart';
import 'authomation_rule_action_incident_task.dart';
import 'authomation_rule_action_playbook.dart';

/// {@template pulumi_sentinel_authomation_rule_authomation_rule_args_doc}
/// The set of arguments for AuthomationRule.
/// {@endtemplate}
/// {@macro pulumi_sentinel_authomation_rule_authomation_rule_args_doc}
class const AuthomationRuleArgs({
  /// One or more `actionIncidentTask` blocks as defined below.
  final pulumi.Input<List<AuthomationRuleActionIncidentTask>?>?
  actionIncidentTasks,

  /// One or more `actionIncident` blocks as defined below.
  final pulumi.Input<List<AuthomationRuleActionIncident>?>? actionIncidents,

  /// One or more `actionPlaybook` blocks as defined below.
  ///
  /// &gt; **Note:** Either one `actionIncident` block or `actionPlaybook` block has to be specified.
  final pulumi.Input<List<AuthomationRuleActionPlaybook>?>? actionPlaybooks,

  /// A JSON array of one or more condition JSON objects as is defined [here](https://learn.microsoft.com/en-us/rest/api/securityinsights/preview/automation-rules/create-or-update?tabs=HTTP#automationruletriggeringlogic).
  final pulumi.Input<String?>? conditionJson,

  /// The display name which should be used for this Sentinel Automation Rule.
  required final pulumi.Input<String> displayName,

  /// Whether this Sentinel Automation Rule is enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The time in RFC3339 format of kind `UTC` that determines when this Automation Rule should expire and be disabled.
  final pulumi.Input<String?>? expiration,

  /// The ID of the Log Analytics Workspace where this Sentinel applies to. Changing this forces a new Sentinel Automation Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The UUID which should be used for this Sentinel Automation Rule. Changing this forces a new Sentinel Automation Rule to be created.
  final pulumi.Input<String?>? name,

  /// The order of this Sentinel Automation Rule. Possible values varies between `1` and `1000`.
  required final pulumi.Input<int> order,

  /// Specifies what triggers this automation rule. Possible values are `Alerts` and `Incidents`. Defaults to `Incidents`.
  final pulumi.Input<String?>? triggersOn,

  /// Specifies when will this automation rule be triggered. Possible values are `Created` and `Updated`. Defaults to `Created`.
  final pulumi.Input<String?>? triggersWhen,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionIncidentTasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthomationRuleActionIncidentTask>,
            List<Map<String, dynamic>>
          >(
            actionIncidentTasks,
            (value) =>
                pulumi.Input.encodeList<
                  AuthomationRuleActionIncidentTask,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'actionIncidents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthomationRuleActionIncident>,
            List<Map<String, dynamic>>
          >(
            actionIncidents,
            (value) =>
                pulumi.Input.encodeList<
                  AuthomationRuleActionIncident,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'actionPlaybooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<AuthomationRuleActionPlaybook>,
            List<Map<String, dynamic>>
          >(
            actionPlaybooks,
            (value) =>
                pulumi.Input.encodeList<
                  AuthomationRuleActionPlaybook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conditionJson': ?conditionJson,
      'displayName': displayName,
      'enabled': ?enabled,
      'expiration': ?expiration,
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'order': order,
      'triggersOn': ?triggersOn,
      'triggersWhen': ?triggersWhen,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionIncidentTasks: pulumi.decodeOptionalInput(
        map['actionIncidentTasks'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthomationRuleActionIncidentTask.fromMap,
        ),
      ),
      actionIncidents: pulumi.decodeOptionalInput(
        map['actionIncidents'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthomationRuleActionIncident.fromMap,
        ),
      ),
      actionPlaybooks: pulumi.decodeOptionalInput(
        map['actionPlaybooks'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthomationRuleActionPlaybook.fromMap,
        ),
      ),
      conditionJson: pulumi.decodeOptionalInput(
        map['conditionJson'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
      triggersOn: pulumi.decodeOptionalInput(
        map['triggersOn'],
        pulumi.decodeString,
      ),
      triggersWhen: pulumi.decodeOptionalInput(
        map['triggersWhen'],
        pulumi.decodeString,
      ),
    );
  }
}
