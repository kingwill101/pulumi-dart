// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'actions_response.dart';
import 'identity_response.dart';
import 'rule_resolve_configuration_response.dart';
import 'scheduled_query_rule_criteria_response.dart';
import 'system_data_response.dart';

/// Result data returned by getScheduledQueryRule.
class const GetScheduledQueryRuleResult({
  /// Actions to invoke when the alert fires.
  final ActionsResponse? actions,

  /// The flag that indicates whether the alert should be automatically resolved or not. The default is true. Relevant only for rules of kinds LogAlert and SimpleLogAlert.
  final bool? autoMitigate,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The flag which indicates whether this scheduled query rule should be stored in the customer's storage. The default is false. Relevant only for rules of the kind LogAlert.
  final bool? checkWorkspaceAlertsStorageConfigured,

  /// The api-version used when creating this alert rule
  final String? createdWithApiVersion,

  /// The rule criteria that defines the conditions of the scheduled query rule.
  final ScheduledQueryRuleCriteriaResponse? criteria,

  /// The description of the scheduled query rule.
  final String? description,

  /// The display name of the alert rule
  final String? displayName,

  /// The flag which indicates whether this scheduled query rule is enabled. Value should be true or false
  final bool? enabled,

  /// The etag field is *not* required. If it is provided in the response body, it must also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? etag,

  /// How often the scheduled query rule is evaluated represented in ISO 8601 duration format. Relevant and required only for rules of the kind LogAlert.
  final String? evaluationFrequency,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity of the resource.
  final IdentityResponse? identity,

  /// True if alert rule is legacy Log Analytic rule
  final bool? isLegacyLogAnalyticsRule,

  /// The flag which indicates whether this scheduled query rule has been configured to be stored in the customer's storage. The default is false.
  final bool? isWorkspaceAlertsStorageConfigured,

  /// Indicates the type of scheduled query rule. The default is LogAlert.
  final String? kind,

  /// The geo-location where the resource lives
  final String? location,

  /// Mute actions for the chosen period of time (in ISO 8601 duration format) after the alert is fired. Relevant only for rules of the kind LogAlert.
  final String? muteActionsDuration,

  /// The name of the resource
  final String? name,

  /// If specified then overrides the query time range (default is WindowSize*NumberOfEvaluationPeriods). Relevant only for rules of the kind LogAlert.
  final String? overrideQueryTimeRange,

  /// Defines the configuration for resolving fired alerts. Relevant only for rules of kinds LogAlert and SimpleLogAlert.
  final RuleResolveConfigurationResponse? resolveConfiguration,

  /// The list of resource id's that this scheduled query rule is scoped to.
  final List<String>? scopes,

  /// Severity of the alert. Should be an integer between [0-4]. Value of 0 is severest. Relevant and required only for rules of the kind LogAlert.
  final double? severity,

  /// The flag which indicates whether the provided query should be validated or not. The default is false. Relevant only for rules of the kind LogAlert.
  final bool? skipQueryValidation,

  /// SystemData of ScheduledQueryRule.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// List of resource type of the target resource(s) on which the alert is created/updated. For example if the scope is a resource group and targetResourceTypes is Microsoft.Compute/virtualMachines, then a different alert will be fired for each virtual machine in the resource group which meet the alert criteria. Relevant only for rules of the kind LogAlert
  final List<String>? targetResourceTypes,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The period of time (in ISO 8601 duration format) on which the Alert query will be executed (bin size). Relevant and required only for rules of the kind LogAlert.
  final String? windowSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions?.toMap(),
      'autoMitigate': ?autoMitigate,
      'azureApiVersion': ?azureApiVersion,
      'checkWorkspaceAlertsStorageConfigured':
          ?checkWorkspaceAlertsStorageConfigured,
      'createdWithApiVersion': ?createdWithApiVersion,
      'criteria': ?criteria?.toMap(),
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'etag': ?etag,
      'evaluationFrequency': ?evaluationFrequency,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'isLegacyLogAnalyticsRule': ?isLegacyLogAnalyticsRule,
      'isWorkspaceAlertsStorageConfigured': ?isWorkspaceAlertsStorageConfigured,
      'kind': ?kind,
      'location': ?location,
      'muteActionsDuration': ?muteActionsDuration,
      'name': ?name,
      'overrideQueryTimeRange': ?overrideQueryTimeRange,
      'resolveConfiguration': ?resolveConfiguration?.toMap(),
      'scopes': ?scopes,
      'severity': ?severity,
      'skipQueryValidation': ?skipQueryValidation,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetResourceTypes': ?targetResourceTypes,
      'type': ?type,
      'windowSize': ?windowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeNullableObject(
        map['actions'],
        ActionsResponse.fromMap,
      ),
      autoMitigate: pulumi.decodeOptional(
        map['autoMitigate'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      checkWorkspaceAlertsStorageConfigured: pulumi.decodeOptional(
        map['checkWorkspaceAlertsStorageConfigured'],
        pulumi.decodeBool,
      ),
      createdWithApiVersion: pulumi.decodeOptional(
        map['createdWithApiVersion'],
        pulumi.decodeString,
      ),
      criteria: pulumi.decodeNullableObject(
        map['criteria'],
        ScheduledQueryRuleCriteriaResponse.fromMap,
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      evaluationFrequency: pulumi.decodeOptional(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      isLegacyLogAnalyticsRule: pulumi.decodeOptional(
        map['isLegacyLogAnalyticsRule'],
        pulumi.decodeBool,
      ),
      isWorkspaceAlertsStorageConfigured: pulumi.decodeOptional(
        map['isWorkspaceAlertsStorageConfigured'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      muteActionsDuration: pulumi.decodeOptional(
        map['muteActionsDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      overrideQueryTimeRange: pulumi.decodeOptional(
        map['overrideQueryTimeRange'],
        pulumi.decodeString,
      ),
      resolveConfiguration: pulumi.decodeNullableObject(
        map['resolveConfiguration'],
        RuleResolveConfigurationResponse.fromMap,
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeNumber),
      skipQueryValidation: pulumi.decodeOptional(
        map['skipQueryValidation'],
        pulumi.decodeBool,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceTypes: pulumi.decodeOptional(
        map['targetResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      windowSize: pulumi.decodeOptional(map['windowSize'], pulumi.decodeString),
    );
  }
}
