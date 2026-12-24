// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_rules_alert_v2_action.dart';
import 'scheduled_query_rules_alert_v2_criteria.dart';
import 'scheduled_query_rules_alert_v2_identity.dart';

/// Input properties used for looking up and filtering ScheduledQueryRulesAlertV2 resources.
class const ScheduledQueryRulesAlertV2State({
  /// An `action` block as defined below.
  final pulumi.Input<ScheduledQueryRulesAlertV2Action?>? action,

  /// Specifies the flag that indicates whether the alert should be automatically resolved or not. Value should be `true` or `false`. The default is `false`.
  final pulumi.Input<bool?>? autoMitigationEnabled,

  /// The api-version used when creating this alert rule.
  final pulumi.Input<String?>? createdWithApiVersion,

  /// A `criteria` block as defined below.
  final pulumi.Input<List<ScheduledQueryRulesAlertV2Criteria>?>? criterias,

  /// Specifies the description of the scheduled query rule.
  final pulumi.Input<String?>? description,

  /// Specifies the display name of the alert rule.
  final pulumi.Input<String?>? displayName,

  /// Specifies the flag which indicates whether this scheduled query rule is enabled. Value should be `true` or `false`. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// How often the scheduled query rule is evaluated, represented in ISO 8601 duration format. Possible values are `PT1M`, `PT5M`, `PT10M`, `PT15M`, `PT30M`, `PT45M`, `PT1H`, `PT2H`, `PT3H`, `PT4H`, `PT5H`, `PT6H`, `P1D`.
  ///
  /// &gt; **Note:** `evaluationFrequency` cannot be greater than the query look back which is `windowDuration`*`numberOfEvaluationPeriods`.
  ///
  /// &gt; **Note:** `evaluationFrequency` cannot be greater than the `muteActionsAfterAlertDuration`.
  final pulumi.Input<String?>? evaluationFrequency,

  /// An `identity` block as defined below.
  final pulumi.Input<ScheduledQueryRulesAlertV2Identity?>? identity,

  /// True if this alert rule is a legacy Log Analytic Rule.
  final pulumi.Input<bool?>? isALegacyLogAnalyticsRule,

  /// The flag indicates whether this Scheduled Query Rule has been configured to be stored in the customer's storage.
  final pulumi.Input<bool?>? isWorkspaceAlertsStorageConfigured,

  /// Specifies the Azure Region where the Monitor Scheduled Query Rule should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Mute actions for the chosen period of time in ISO 8601 duration format after the alert is fired. Possible values are `PT5M`, `PT10M`, `PT15M`, `PT30M`, `PT45M`, `PT1H`, `PT2H`, `PT3H`, `PT4H`, `PT5H`, `PT6H`, `P1D` and `P2D`.
  ///
  /// &gt; **Note:** `autoMitigationEnabled` and `muteActionsAfterAlertDuration` are mutually exclusive and cannot both be set.
  final pulumi.Input<String?>? muteActionsAfterAlertDuration,

  /// Specifies the name which should be used for this Monitor Scheduled Query Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Set this if the alert evaluation period is different from the query time range. If not specified, the value is `windowDuration`*`numberOfEvaluationPeriods`. Possible values are `PT5M`, `PT10M`, `PT15M`, `PT20M`, `PT30M`, `PT45M`, `PT1H`, `PT2H`, `PT3H`, `PT4H`, `PT5H`, `PT6H`, `P1D` and `P2D`.
  ///
  /// &gt; **Note:** `queryTimeRangeOverride` cannot be less than the query look back which is `windowDuration`*`numberOfEvaluationPeriods`.
  final pulumi.Input<String?>? queryTimeRangeOverride,

  /// Specifies the name of the Resource Group where the Monitor Scheduled Query Rule should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Specifies the list of resource IDs that this scheduled query rule is scoped to. Changing this forces a new resource to be created. Currently, the API supports exactly 1 resource ID in the scopes list.
  final pulumi.Input<String?>? scopes,

  /// Severity of the alert. Should be an integer between 0 and 4. Value of 0 is severest.
  final pulumi.Input<int?>? severity,

  /// Specifies the flag which indicates whether the provided query should be validated or not. The default is false.
  final pulumi.Input<bool?>? skipQueryValidation,

  /// A mapping of tags which should be assigned to the Monitor Scheduled Query Rule.
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of resource type of the target resource(s) on which the alert is created/updated. For example if the scope is a resource group and targetResourceTypes is `Microsoft.Compute/virtualMachines`, then a different alert will be fired for each virtual machine in the resource group which meet the alert criteria.
  final pulumi.Input<List<String>?>? targetResourceTypes,

  /// Specifies the period of time in ISO 8601 duration format on which the Scheduled Query Rule will be executed (bin size). If `evaluationFrequency` is `PT1M`, possible values are `PT1M`, `PT5M`, `PT10M`, `PT15M`, `PT30M`, `PT45M`, `PT1H`, `PT2H`, `PT3H`, `PT4H`, `PT5H`, and `PT6H`. Otherwise, possible values are `PT5M`, `PT10M`, `PT15M`, `PT30M`, `PT45M`, `PT1H`, `PT2H`, `PT3H`, `PT4H`, `PT5H`, `PT6H`, `P1D`, and `P2D`.
  final pulumi.Input<String?>? windowDuration,

  /// Specifies the flag which indicates whether this scheduled query rule check if storage is configured. Value should be `true` or `false`. The default is `false`.
  final pulumi.Input<bool?>? workspaceAlertsStorageEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledQueryRulesAlertV2Action,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'autoMitigationEnabled': ?autoMitigationEnabled,
      'createdWithApiVersion': ?createdWithApiVersion,
      'criterias':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduledQueryRulesAlertV2Criteria>,
            List<Map<String, dynamic>>
          >(
            criterias,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRulesAlertV2Criteria,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'evaluationFrequency': ?evaluationFrequency,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledQueryRulesAlertV2Identity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'isALegacyLogAnalyticsRule': ?isALegacyLogAnalyticsRule,
      'isWorkspaceAlertsStorageConfigured': ?isWorkspaceAlertsStorageConfigured,
      'location': ?location,
      'muteActionsAfterAlertDuration': ?muteActionsAfterAlertDuration,
      'name': ?name,
      'queryTimeRangeOverride': ?queryTimeRangeOverride,
      'resourceGroupName': ?resourceGroupName,
      'scopes': ?scopes,
      'severity': ?severity,
      'skipQueryValidation': ?skipQueryValidation,
      'tags': ?tags,
      'targetResourceTypes': ?targetResourceTypes,
      'windowDuration': ?windowDuration,
      'workspaceAlertsStorageEnabled': ?workspaceAlertsStorageEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        ScheduledQueryRulesAlertV2Action.fromMap,
      ),
      autoMitigationEnabled: pulumi.decodeOptionalInput(
        map['autoMitigationEnabled'],
        pulumi.decodeBool,
      ),
      createdWithApiVersion: pulumi.decodeOptionalInput(
        map['createdWithApiVersion'],
        pulumi.decodeString,
      ),
      criterias: pulumi.decodeOptionalInput(
        map['criterias'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRulesAlertV2Criteria.fromMap,
        ),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ScheduledQueryRulesAlertV2Identity.fromMap,
      ),
      isALegacyLogAnalyticsRule: pulumi.decodeOptionalInput(
        map['isALegacyLogAnalyticsRule'],
        pulumi.decodeBool,
      ),
      isWorkspaceAlertsStorageConfigured: pulumi.decodeOptionalInput(
        map['isWorkspaceAlertsStorageConfigured'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      muteActionsAfterAlertDuration: pulumi.decodeOptionalInput(
        map['muteActionsAfterAlertDuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryTimeRangeOverride: pulumi.decodeOptionalInput(
        map['queryTimeRangeOverride'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(map['scopes'], pulumi.decodeString),
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
      skipQueryValidation: pulumi.decodeOptionalInput(
        map['skipQueryValidation'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceTypes: pulumi.decodeOptionalInput(
        map['targetResourceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      windowDuration: pulumi.decodeOptionalInput(
        map['windowDuration'],
        pulumi.decodeString,
      ),
      workspaceAlertsStorageEnabled: pulumi.decodeOptionalInput(
        map['workspaceAlertsStorageEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
