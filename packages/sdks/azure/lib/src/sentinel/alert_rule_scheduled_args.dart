// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_scheduled_alert_details_override.dart';
import 'alert_rule_scheduled_entity_mapping.dart';
import 'alert_rule_scheduled_event_grouping.dart';
import 'alert_rule_scheduled_incident.dart';
import 'alert_rule_scheduled_sentinel_entity_mapping.dart';

/// {@template pulumi_sentinel_alert_rule_scheduled_alert_rule_scheduled_args_doc}
/// The set of arguments for AlertRuleScheduled.
/// {@endtemplate}
/// {@macro pulumi_sentinel_alert_rule_scheduled_alert_rule_scheduled_args_doc}
class const AlertRuleScheduledArgs({
  /// An `alertDetailsOverride` block as defined below.
  final pulumi.Input<List<AlertRuleScheduledAlertDetailsOverride>?>?
  alertDetailsOverrides,

  /// The GUID of the alert rule template which is used for this Sentinel Scheduled Alert Rule. Changing this forces a new Sentinel Scheduled Alert Rule to be created.
  final pulumi.Input<String?>? alertRuleTemplateGuid,

  /// The version of the alert rule template which is used for this Sentinel Scheduled Alert Rule.
  final pulumi.Input<String?>? alertRuleTemplateVersion,

  /// A map of string key-value pairs of columns to be attached to this Sentinel Scheduled Alert Rule. The key will appear as the field name in alerts and the value is the event parameter you wish to surface in the alerts.
  final pulumi.Input<Map<String, String>?>? customDetails,

  /// The description of this Sentinel Scheduled Alert Rule.
  final pulumi.Input<String?>? description,

  /// The friendly name of this Sentinel Scheduled Alert Rule.
  required final pulumi.Input<String> displayName,

  /// Should the Sentinel Scheduled Alert Rule be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A list of `entityMapping` blocks as defined below.
  final pulumi.Input<List<AlertRuleScheduledEntityMapping>?>? entityMappings,

  /// A `eventGrouping` block as defined below.
  final pulumi.Input<AlertRuleScheduledEventGrouping?>? eventGrouping,

  /// A `incident` block as defined below.
  final pulumi.Input<AlertRuleScheduledIncident?>? incident,

  /// The ID of the Log Analytics Workspace this Sentinel Scheduled Alert Rule belongs to. Changing this forces a new Sentinel Scheduled Alert Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Sentinel Scheduled Alert Rule. Changing this forces a new Sentinel Scheduled Alert Rule to be created.
  final pulumi.Input<String?>? name,

  /// The query of this Sentinel Scheduled Alert Rule.
  required final pulumi.Input<String> query,

  /// The ISO 8601 timespan duration between two consecutive queries. Defaults to `PT5H`.
  final pulumi.Input<String?>? queryFrequency,

  /// The ISO 8601 timespan duration, which determine the time period of the data covered by the query. For example, it can query the past 10 minutes of data, or the past 6 hours of data. Defaults to `PT5H`.
  ///
  /// &gt; **Note:** `queryPeriod` must larger than or equal to `queryFrequency`, which ensures there is no gaps in the overall query coverage.
  final pulumi.Input<String?>? queryPeriod,

  /// A list of `sentinelEntityMapping` blocks as defined below.
  ///
  /// &gt; **Note:** `entityMapping` and `sentinelEntityMapping` together can't exceed 10.
  final pulumi.Input<List<AlertRuleScheduledSentinelEntityMapping>?>?
  sentinelEntityMappings,

  /// The alert severity of this Sentinel Scheduled Alert Rule. Possible values are `High`, `Medium`, `Low` and `Informational`.
  required final pulumi.Input<String> severity,

  /// If `suppressionEnabled` is `true`, this is ISO 8601 timespan duration, which specifies the amount of time the query should stop running after alert is generated. Defaults to `PT5H`.
  ///
  /// &gt; **Note:** `suppressionDuration` must larger than or equal to `queryFrequency`, otherwise the suppression has no actual effect since no query will happen during the suppression duration.
  final pulumi.Input<String?>? suppressionDuration,

  /// Should the Sentinel Scheduled Alert Rulea stop running query after alert is generated? Defaults to `false`.
  final pulumi.Input<bool?>? suppressionEnabled,

  /// A list of categories of attacks by which to classify the rule. Possible values are `Collection`, `CommandAndControl`, `CredentialAccess`, `DefenseEvasion`, `Discovery`, `Execution`, `Exfiltration`, `ImpairProcessControl`, `InhibitResponseFunction`, `Impact`, `InitialAccess`, `LateralMovement`, `Persistence`, `PrivilegeEscalation`, `PreAttack`, `Reconnaissance` and `ResourceDevelopment`.
  final pulumi.Input<List<String>?>? tactics,

  /// A list of techniques of attacks by which to classify the rule.
  final pulumi.Input<List<String>?>? techniques,

  /// The alert trigger operator, combined with `triggerThreshold`, setting alert threshold of this Sentinel Scheduled Alert Rule. Possible values are `Equal`, `GreaterThan`, `LessThan`, `NotEqual`. Defaults to `GreaterThan`.
  final pulumi.Input<String?>? triggerOperator,

  /// The baseline number of query results generated, combined with `triggerOperator`, setting alert threshold of this Sentinel Scheduled Alert Rule. Defaults to `0`.
  final pulumi.Input<int?>? triggerThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertDetailsOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleScheduledAlertDetailsOverride>,
            List<Map<String, dynamic>>
          >(
            alertDetailsOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleScheduledAlertDetailsOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alertRuleTemplateGuid': ?alertRuleTemplateGuid,
      'alertRuleTemplateVersion': ?alertRuleTemplateVersion,
      'customDetails': ?customDetails,
      'description': ?description,
      'displayName': displayName,
      'enabled': ?enabled,
      'entityMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleScheduledEntityMapping>,
            List<Map<String, dynamic>>
          >(
            entityMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleScheduledEntityMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventGrouping':
          ?pulumi.Input.mapOptionalInputValue<
            AlertRuleScheduledEventGrouping,
            Map<String, dynamic>
          >(eventGrouping, (value) => value.toMap()),
      'incident':
          ?pulumi.Input.mapOptionalInputValue<
            AlertRuleScheduledIncident,
            Map<String, dynamic>
          >(incident, (value) => value.toMap()),
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'query': query,
      'queryFrequency': ?queryFrequency,
      'queryPeriod': ?queryPeriod,
      'sentinelEntityMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleScheduledSentinelEntityMapping>,
            List<Map<String, dynamic>>
          >(
            sentinelEntityMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleScheduledSentinelEntityMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severity': severity,
      'suppressionDuration': ?suppressionDuration,
      'suppressionEnabled': ?suppressionEnabled,
      'tactics': ?tactics,
      'techniques': ?techniques,
      'triggerOperator': ?triggerOperator,
      'triggerThreshold': ?triggerThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertDetailsOverrides: pulumi.decodeOptionalInput(
        map['alertDetailsOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleScheduledAlertDetailsOverride.fromMap,
        ),
      ),
      alertRuleTemplateGuid: pulumi.decodeOptionalInput(
        map['alertRuleTemplateGuid'],
        pulumi.decodeString,
      ),
      alertRuleTemplateVersion: pulumi.decodeOptionalInput(
        map['alertRuleTemplateVersion'],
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
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      entityMappings: pulumi.decodeOptionalInput(
        map['entityMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleScheduledEntityMapping.fromMap,
        ),
      ),
      eventGrouping: pulumi.decodeOptionalObjectInput(
        map['eventGrouping'],
        AlertRuleScheduledEventGrouping.fromMap,
      ),
      incident: pulumi.decodeOptionalObjectInput(
        map['incident'],
        AlertRuleScheduledIncident.fromMap,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      queryFrequency: pulumi.decodeOptionalInput(
        map['queryFrequency'],
        pulumi.decodeString,
      ),
      queryPeriod: pulumi.decodeOptionalInput(
        map['queryPeriod'],
        pulumi.decodeString,
      ),
      sentinelEntityMappings: pulumi.decodeOptionalInput(
        map['sentinelEntityMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleScheduledSentinelEntityMapping.fromMap,
        ),
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      suppressionDuration: pulumi.decodeOptionalInput(
        map['suppressionDuration'],
        pulumi.decodeString,
      ),
      suppressionEnabled: pulumi.decodeOptionalInput(
        map['suppressionEnabled'],
        pulumi.decodeBool,
      ),
      tactics: pulumi.decodeOptionalInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      techniques: pulumi.decodeOptionalInput(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      triggerOperator: pulumi.decodeOptionalInput(
        map['triggerOperator'],
        pulumi.decodeString,
      ),
      triggerThreshold: pulumi.decodeOptionalInput(
        map['triggerThreshold'],
        pulumi.decodeInt,
      ),
    );
  }
}
