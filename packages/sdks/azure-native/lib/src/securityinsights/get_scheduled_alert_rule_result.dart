// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_details_override_response.dart';
import 'entity_mapping_response.dart';
import 'event_grouping_settings_response.dart';
import 'incident_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScheduledAlertRule.
class const GetScheduledAlertRuleResult({
  /// The alert details override settings
  final AlertDetailsOverrideResponse? alertDetailsOverride,

  /// The Name of the alert rule template used to create this rule.
  final String? alertRuleTemplateName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Dictionary of string key-value pairs of columns to be attached to the alert
  final Map<String, String>? customDetails,

  /// The description of the alert rule.
  final String? description,

  /// The display name for alerts created by this alert rule.
  final String? displayName,

  /// Determines whether this alert rule is enabled or disabled.
  final bool? enabled,

  /// Array of the entity mappings of the alert rule
  final List<EntityMappingResponse>? entityMappings,

  /// Etag of the azure resource
  final String? etag,

  /// The event grouping settings.
  final EventGroupingSettingsResponse? eventGroupingSettings,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The settings of the incidents that created from alerts triggered by this analytics rule
  final IncidentConfigurationResponse? incidentConfiguration,

  /// The kind of the alert rule
  /// Expected value is 'Scheduled'.
  final String? kind,

  /// The last time that this alert rule has been modified.
  final String? lastModifiedUtc,

  /// The name of the resource
  final String? name,

  /// The query that creates alerts for this rule.
  final String? query,

  /// The frequency (in ISO 8601 duration format) for this alert rule to run.
  final String? queryFrequency,

  /// The period (in ISO 8601 duration format) that this alert rule looks at.
  final String? queryPeriod,

  /// The severity for alerts created by this alert rule.
  final String? severity,

  /// The suppression (in ISO 8601 duration format) to wait since last time this alert rule been triggered.
  final String? suppressionDuration,

  /// Determines whether the suppression for this alert rule is enabled or disabled.
  final bool? suppressionEnabled,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The tactics of the alert rule
  final List<String>? tactics,

  /// The techniques of the alert rule
  final List<String>? techniques,

  /// The version of the alert rule template used to create this rule - in format &lt;a.b.c&gt;, where all are numbers, for example 0 &lt;1.0.2&gt;
  final String? templateVersion,

  /// The operation against the threshold that triggers alert rule.
  final String? triggerOperator,

  /// The threshold triggers this alert rule.
  final int? triggerThreshold,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertDetailsOverride': ?alertDetailsOverride?.toMap(),
      'alertRuleTemplateName': ?alertRuleTemplateName,
      'azureApiVersion': ?azureApiVersion,
      'customDetails': ?customDetails,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'entityMappings': ?switch (entityMappings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EntityMappingResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'eventGroupingSettings': ?eventGroupingSettings?.toMap(),
      'id': ?id,
      'incidentConfiguration': ?incidentConfiguration?.toMap(),
      'kind': ?kind,
      'lastModifiedUtc': ?lastModifiedUtc,
      'name': ?name,
      'query': ?query,
      'queryFrequency': ?queryFrequency,
      'queryPeriod': ?queryPeriod,
      'severity': ?severity,
      'suppressionDuration': ?suppressionDuration,
      'suppressionEnabled': ?suppressionEnabled,
      'systemData': ?systemData?.toMap(),
      'tactics': ?tactics,
      'techniques': ?techniques,
      'templateVersion': ?templateVersion,
      'triggerOperator': ?triggerOperator,
      'triggerThreshold': ?triggerThreshold,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertDetailsOverride: pulumi.decodeNullableObject(
        map['alertDetailsOverride'],
        AlertDetailsOverrideResponse.fromMap,
      ),
      alertRuleTemplateName: pulumi.decodeOptional(
        map['alertRuleTemplateName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customDetails: pulumi.decodeOptional(
        map['customDetails'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      entityMappings: pulumi.decodeOptional(
        map['entityMappings'],
        (value) =>
            pulumi.decodeObjectList(value, EntityMappingResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventGroupingSettings: pulumi.decodeNullableObject(
        map['eventGroupingSettings'],
        EventGroupingSettingsResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      incidentConfiguration: pulumi.decodeNullableObject(
        map['incidentConfiguration'],
        IncidentConfigurationResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastModifiedUtc: pulumi.decodeOptional(
        map['lastModifiedUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptional(map['query'], pulumi.decodeString),
      queryFrequency: pulumi.decodeOptional(
        map['queryFrequency'],
        pulumi.decodeString,
      ),
      queryPeriod: pulumi.decodeOptional(
        map['queryPeriod'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeString),
      suppressionDuration: pulumi.decodeOptional(
        map['suppressionDuration'],
        pulumi.decodeString,
      ),
      suppressionEnabled: pulumi.decodeOptional(
        map['suppressionEnabled'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tactics: pulumi.decodeOptional(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      techniques: pulumi.decodeOptional(
        map['techniques'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      templateVersion: pulumi.decodeOptional(
        map['templateVersion'],
        pulumi.decodeString,
      ),
      triggerOperator: pulumi.decodeOptional(
        map['triggerOperator'],
        pulumi.decodeString,
      ),
      triggerThreshold: pulumi.decodeOptional(
        map['triggerThreshold'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
