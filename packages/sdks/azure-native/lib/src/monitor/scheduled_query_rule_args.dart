// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'actions.dart';
import 'identity.dart';
import 'rule_resolve_configuration.dart';
import 'scheduled_query_rule_criteria.dart';

/// {@template pulumi_monitor_scheduled_query_rule_args_doc}
/// The set of arguments for ScheduledQueryRule.
/// {@endtemplate}
/// {@macro pulumi_monitor_scheduled_query_rule_args_doc}
class const ScheduledQueryRuleArgs({
  /// Actions to invoke when the alert fires.
  final pulumi.Input<Actions?>? actions,

  /// The flag that indicates whether the alert should be automatically resolved or not. The default is true. Relevant only for rules of kinds LogAlert and SimpleLogAlert.
  final pulumi.Input<bool?>? autoMitigate,

  /// The flag which indicates whether this scheduled query rule should be stored in the customer's storage. The default is false. Relevant only for rules of the kind LogAlert.
  final pulumi.Input<bool?>? checkWorkspaceAlertsStorageConfigured,

  /// The rule criteria that defines the conditions of the scheduled query rule.
  required final pulumi.Input<ScheduledQueryRuleCriteria> criteria,

  /// The description of the scheduled query rule.
  final pulumi.Input<String?>? description,

  /// The display name of the alert rule
  final pulumi.Input<String?>? displayName,

  /// The flag which indicates whether this scheduled query rule is enabled. Value should be true or false
  required final pulumi.Input<bool> enabled,

  /// How often the scheduled query rule is evaluated represented in ISO 8601 duration format. Relevant and required only for rules of the kind LogAlert.
  final pulumi.Input<String?>? evaluationFrequency,

  /// The identity of the resource.
  final pulumi.Input<Identity?>? identity,

  /// Indicates the type of scheduled query rule. The default is LogAlert.
  final pulumi.Input<dynamic>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Mute actions for the chosen period of time (in ISO 8601 duration format) after the alert is fired. Relevant only for rules of the kind LogAlert.
  final pulumi.Input<String?>? muteActionsDuration,

  /// If specified then overrides the query time range (default is WindowSize*NumberOfEvaluationPeriods). Relevant only for rules of the kind LogAlert.
  final pulumi.Input<String?>? overrideQueryTimeRange,

  /// Defines the configuration for resolving fired alerts. Relevant only for rules of kinds LogAlert and SimpleLogAlert.
  final pulumi.Input<RuleResolveConfiguration?>? resolveConfiguration,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the rule.
  final pulumi.Input<String?>? ruleName,

  /// The list of resource id's that this scheduled query rule is scoped to.
  required final pulumi.Input<List<String>> scopes,

  /// Severity of the alert. Should be an integer between [0-4]. Value of 0 is severest. Relevant and required only for rules of the kind LogAlert.
  final pulumi.Input<double?>? severity,

  /// The flag which indicates whether the provided query should be validated or not. The default is false. Relevant only for rules of the kind LogAlert.
  final pulumi.Input<bool?>? skipQueryValidation,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// List of resource type of the target resource(s) on which the alert is created/updated. For example if the scope is a resource group and targetResourceTypes is Microsoft.Compute/virtualMachines, then a different alert will be fired for each virtual machine in the resource group which meet the alert criteria. Relevant only for rules of the kind LogAlert
  final pulumi.Input<List<String>?>? targetResourceTypes,

  /// The period of time (in ISO 8601 duration format) on which the Alert query will be executed (bin size). Relevant and required only for rules of the kind LogAlert.
  final pulumi.Input<String?>? windowSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<Actions, Map<String, dynamic>>(
            actions,
            (value) => value.toMap(),
          ),
      'autoMitigate': ?autoMitigate,
      'checkWorkspaceAlertsStorageConfigured':
          ?checkWorkspaceAlertsStorageConfigured,
      'criteria':
          pulumi.Input.mapInputValue<
            ScheduledQueryRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'enabled': enabled,
      'evaluationFrequency': ?evaluationFrequency,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'kind': ?kind,
      'location': ?location,
      'muteActionsDuration': ?muteActionsDuration,
      'overrideQueryTimeRange': ?overrideQueryTimeRange,
      'resolveConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RuleResolveConfiguration,
            Map<String, dynamic>
          >(resolveConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'ruleName': ?ruleName,
      'scopes': scopes,
      'severity': ?severity,
      'skipQueryValidation': ?skipQueryValidation,
      'tags': ?tags,
      'targetResourceTypes': ?targetResourceTypes,
      'windowSize': ?windowSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalObjectInput(
        map['actions'],
        Actions.fromMap,
      ),
      autoMitigate: pulumi.decodeOptionalInput(
        map['autoMitigate'],
        pulumi.decodeBool,
      ),
      checkWorkspaceAlertsStorageConfigured: pulumi.decodeOptionalInput(
        map['checkWorkspaceAlertsStorageConfigured'],
        pulumi.decodeBool,
      ),
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        ScheduledQueryRuleCriteria.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      muteActionsDuration: pulumi.decodeOptionalInput(
        map['muteActionsDuration'],
        pulumi.decodeString,
      ),
      overrideQueryTimeRange: pulumi.decodeOptionalInput(
        map['overrideQueryTimeRange'],
        pulumi.decodeString,
      ),
      resolveConfiguration: pulumi.decodeOptionalObjectInput(
        map['resolveConfiguration'],
        RuleResolveConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeOptionalInput(
        map['severity'],
        pulumi.decodeNumber,
      ),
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
      windowSize: pulumi.decodeOptionalInput(
        map['windowSize'],
        pulumi.decodeString,
      ),
    );
  }
}
