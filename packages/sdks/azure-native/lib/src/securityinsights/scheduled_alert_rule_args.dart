// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_details_override.dart';
import 'entity_mapping.dart';
import 'event_grouping_settings.dart';
import 'incident_configuration.dart';
import 'trigger_operator.dart';

/// {@template pulumi_securityinsights_scheduled_alert_rule_args_doc}
/// The set of arguments for ScheduledAlertRule.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_scheduled_alert_rule_args_doc}
class const ScheduledAlertRuleArgs({
  /// The alert details override settings
  final pulumi.Input<AlertDetailsOverride?>? alertDetailsOverride,

  /// The Name of the alert rule template used to create this rule.
  final pulumi.Input<String?>? alertRuleTemplateName,

  /// Dictionary of string key-value pairs of columns to be attached to the alert
  final pulumi.Input<Map<String, String>?>? customDetails,

  /// The description of the alert rule.
  final pulumi.Input<String?>? description,

  /// The display name for alerts created by this alert rule.
  required final pulumi.Input<String> displayName,

  /// Determines whether this alert rule is enabled or disabled.
  required final pulumi.Input<bool> enabled,

  /// Array of the entity mappings of the alert rule
  final pulumi.Input<List<EntityMapping>?>? entityMappings,

  /// The event grouping settings.
  final pulumi.Input<EventGroupingSettings?>? eventGroupingSettings,

  /// The settings of the incidents that created from alerts triggered by this analytics rule
  final pulumi.Input<IncidentConfiguration?>? incidentConfiguration,

  /// The kind of the alert rule
  /// Expected value is 'Scheduled'.
  required final pulumi.Input<String> kind,

  /// The query that creates alerts for this rule.
  required final pulumi.Input<String> query,

  /// The frequency (in ISO 8601 duration format) for this alert rule to run.
  required final pulumi.Input<String> queryFrequency,

  /// The period (in ISO 8601 duration format) that this alert rule looks at.
  required final pulumi.Input<String> queryPeriod,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Alert rule ID
  final pulumi.Input<String?>? ruleId,

  /// The severity for alerts created by this alert rule.
  required final pulumi.Input<dynamic> severity,

  /// The suppression (in ISO 8601 duration format) to wait since last time this alert rule been triggered.
  required final pulumi.Input<String> suppressionDuration,

  /// Determines whether the suppression for this alert rule is enabled or disabled.
  required final pulumi.Input<bool> suppressionEnabled,

  /// The tactics of the alert rule
  final pulumi.Input<List<dynamic>?>? tactics,

  /// The techniques of the alert rule
  final pulumi.Input<List<String>?>? techniques,

  /// The version of the alert rule template used to create this rule - in format &lt;a.b.c&gt;, where all are numbers, for example 0 &lt;1.0.2&gt;
  final pulumi.Input<String?>? templateVersion,

  /// The operation against the threshold that triggers alert rule.
  required final pulumi.Input<TriggerOperator> triggerOperator,

  /// The threshold triggers this alert rule.
  required final pulumi.Input<int> triggerThreshold,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertDetailsOverride':
          ?pulumi.Input.mapOptionalInputValue<
            AlertDetailsOverride,
            Map<String, dynamic>
          >(alertDetailsOverride, (value) => value.toMap()),
      'alertRuleTemplateName': ?alertRuleTemplateName,
      'customDetails': ?customDetails,
      'description': ?description,
      'displayName': displayName,
      'enabled': enabled,
      'entityMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntityMapping>,
            List<Map<String, dynamic>>
          >(
            entityMappings,
            (value) =>
                pulumi.Input.encodeList<EntityMapping, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'eventGroupingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            EventGroupingSettings,
            Map<String, dynamic>
          >(eventGroupingSettings, (value) => value.toMap()),
      'incidentConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            IncidentConfiguration,
            Map<String, dynamic>
          >(incidentConfiguration, (value) => value.toMap()),
      'kind': kind,
      'query': query,
      'queryFrequency': queryFrequency,
      'queryPeriod': queryPeriod,
      'resourceGroupName': resourceGroupName,
      'ruleId': ?ruleId,
      'severity': severity,
      'suppressionDuration': suppressionDuration,
      'suppressionEnabled': suppressionEnabled,
      'tactics': ?tactics,
      'techniques': ?techniques,
      'templateVersion': ?templateVersion,
      'triggerOperator': pulumi.Input.mapInputValue<TriggerOperator, String>(
        triggerOperator,
        (value) => value.wireValue,
      ),
      'triggerThreshold': triggerThreshold,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertDetailsOverride: pulumi.decodeOptionalObjectInput(
        map['alertDetailsOverride'],
        AlertDetailsOverride.fromMap,
      ),
      alertRuleTemplateName: pulumi.decodeOptionalInput(
        map['alertRuleTemplateName'],
        pulumi.decodeString,
      ),
      customDetails: pulumi.decodeOptionalInput(
        map['customDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      entityMappings: pulumi.decodeOptionalInput(
        map['entityMappings'],
        (value) => pulumi.decodeObjectList(value, EntityMapping.fromMap),
      ),
      eventGroupingSettings: pulumi.decodeOptionalObjectInput(
        map['eventGroupingSettings'],
        EventGroupingSettings.fromMap,
      ),
      incidentConfiguration: pulumi.decodeOptionalObjectInput(
        map['incidentConfiguration'],
        IncidentConfiguration.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      queryFrequency: pulumi.decodeInput(
        map['queryFrequency'],
        pulumi.decodeString,
      ),
      queryPeriod: pulumi.decodeInput(map['queryPeriod'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      severity: pulumi.decodeInput(map['severity'], (value) => value),
      suppressionDuration: pulumi.decodeInput(
        map['suppressionDuration'],
        pulumi.decodeString,
      ),
      suppressionEnabled: pulumi.decodeInput(
        map['suppressionEnabled'],
        pulumi.decodeBool,
      ),
      tactics: pulumi.decodeOptionalInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      templateVersion: pulumi.decodeOptionalInput(
        map['templateVersion'],
        pulumi.decodeString,
      ),
      triggerOperator: pulumi.decodeEnumInput(
        map['triggerOperator'],
        TriggerOperator.fromValue,
      ),
      triggerThreshold: pulumi.decodeInput(
        map['triggerThreshold'],
        pulumi.decodeInt,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
