// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_nrt_alert_details_override.dart';
import 'alert_rule_nrt_entity_mapping.dart';
import 'alert_rule_nrt_event_grouping.dart';
import 'alert_rule_nrt_incident.dart';
import 'alert_rule_nrt_sentinel_entity_mapping.dart';

/// {@template pulumi_sentinel_alert_rule_nrt_alert_rule_nrt_args_doc}
/// The set of arguments for AlertRuleNrt.
/// {@endtemplate}
/// {@macro pulumi_sentinel_alert_rule_nrt_alert_rule_nrt_args_doc}
class const AlertRuleNrtArgs({
  /// An `alertDetailsOverride` block as defined below.
  final pulumi.Input<List<AlertRuleNrtAlertDetailsOverride>?>?
  alertDetailsOverrides,

  /// The GUID of the alert rule template which is used for this Sentinel NRT Alert Rule. Changing this forces a new Sentinel NRT Alert Rule to be created.
  final pulumi.Input<String?>? alertRuleTemplateGuid,

  /// The version of the alert rule template which is used for this Sentinel NRT Alert Rule. Changing this forces a new Sentinel NRT Alert Rule to be created.
  final pulumi.Input<String?>? alertRuleTemplateVersion,

  /// A map of string key-value pairs of columns to be attached to this Sentinel NRT Alert Rule. The key will appear as the field name in alerts and the value is the event parameter you wish to surface in the alerts.
  final pulumi.Input<Map<String, String>?>? customDetails,

  /// The description of this Sentinel NRT Alert Rule.
  final pulumi.Input<String?>? description,

  /// The friendly name of this Sentinel NRT Alert Rule.
  required final pulumi.Input<String> displayName,

  /// Should the Sentinel NRT Alert Rule be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// A list of `entityMapping` blocks as defined below.
  final pulumi.Input<List<AlertRuleNrtEntityMapping>?>? entityMappings,

  /// A `eventGrouping` block as defined below.
  required final pulumi.Input<AlertRuleNrtEventGrouping> eventGrouping,

  /// A `incident` block as defined below.
  final pulumi.Input<AlertRuleNrtIncident?>? incident,

  /// The ID of the Log Analytics Workspace this Sentinel NRT Alert Rule belongs to. Changing this forces a new Sentinel NRT Alert Rule to be created.
  required final pulumi.Input<String> logAnalyticsWorkspaceId,

  /// The name which should be used for this Sentinel NRT Alert Rule. Changing this forces a new Sentinel NRT Alert Rule to be created.
  final pulumi.Input<String?>? name,

  /// The query of this Sentinel NRT Alert Rule.
  required final pulumi.Input<String> query,

  /// A list of `sentinelEntityMapping` blocks as defined below.
  ///
  /// &gt; **Note:** `entityMapping` and `sentinelEntityMapping` together can't exceed 5.
  final pulumi.Input<List<AlertRuleNrtSentinelEntityMapping>?>?
  sentinelEntityMappings,

  /// The alert severity of this Sentinel NRT Alert Rule. Possible values are `High`, `Medium`, `Low` and `Informational`.
  required final pulumi.Input<String> severity,

  /// If `suppressionEnabled` is `true`, this is ISO 8601 timespan duration, which specifies the amount of time the query should stop running after alert is generated. Defaults to `PT5H`.
  final pulumi.Input<String?>? suppressionDuration,

  /// Should the Sentinel NRT Alert Rulea stop running query after alert is generated? Defaults to `false`.
  final pulumi.Input<bool?>? suppressionEnabled,

  /// A list of categories of attacks by which to classify the rule. Possible values are `Collection`, `CommandAndControl`, `CredentialAccess`, `DefenseEvasion`, `Discovery`, `Execution`, `Exfiltration`, `Impact`, `ImpairProcessControl`, `InhibitResponseFunction`, `InitialAccess`, `LateralMovement`, `Persistence`, `PreAttack`, `PrivilegeEscalation`, `Reconnaissance` and `ResourceDevelopment`.
  final pulumi.Input<List<String>?>? tactics,

  /// A list of techniques of attacks by which to classify the rule.
  final pulumi.Input<List<String>?>? techniques,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertDetailsOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleNrtAlertDetailsOverride>,
            List<Map<String, dynamic>>
          >(
            alertDetailsOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleNrtAlertDetailsOverride,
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
            List<AlertRuleNrtEntityMapping>,
            List<Map<String, dynamic>>
          >(
            entityMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleNrtEntityMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventGrouping':
          pulumi.Input.mapInputValue<
            AlertRuleNrtEventGrouping,
            Map<String, dynamic>
          >(eventGrouping, (value) => value.toMap()),
      'incident':
          ?pulumi.Input.mapOptionalInputValue<
            AlertRuleNrtIncident,
            Map<String, dynamic>
          >(incident, (value) => value.toMap()),
      'logAnalyticsWorkspaceId': logAnalyticsWorkspaceId,
      'name': ?name,
      'query': query,
      'sentinelEntityMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AlertRuleNrtSentinelEntityMapping>,
            List<Map<String, dynamic>>
          >(
            sentinelEntityMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AlertRuleNrtSentinelEntityMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'severity': severity,
      'suppressionDuration': ?suppressionDuration,
      'suppressionEnabled': ?suppressionEnabled,
      'tactics': ?tactics,
      'techniques': ?techniques,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertDetailsOverrides: pulumi.decodeOptionalInput(
        map['alertDetailsOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleNrtAlertDetailsOverride.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, AlertRuleNrtEntityMapping.fromMap),
      ),
      eventGrouping: pulumi.decodeObjectInput(
        map['eventGrouping'],
        AlertRuleNrtEventGrouping.fromMap,
      ),
      incident: pulumi.decodeOptionalObjectInput(
        map['incident'],
        AlertRuleNrtIncident.fromMap,
      ),
      logAnalyticsWorkspaceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      sentinelEntityMappings: pulumi.decodeOptionalInput(
        map['sentinelEntityMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          AlertRuleNrtSentinelEntityMapping.fromMap,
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
    );
  }
}
