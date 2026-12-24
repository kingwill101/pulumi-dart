// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_rules_alert_action.dart';
import 'scheduled_query_rules_alert_trigger.dart';

/// {@template pulumi_monitoring_scheduled_query_rules_alert_scheduled_query_rules_alert_args_doc}
/// The set of arguments for ScheduledQueryRulesAlert.
/// {@endtemplate}
/// {@macro pulumi_monitoring_scheduled_query_rules_alert_scheduled_query_rules_alert_args_doc}
class const ScheduledQueryRulesAlertArgs({
  /// An `action` block as defined below.
  required final pulumi.Input<ScheduledQueryRulesAlertAction> action,

  /// List of Resource IDs referred into query.
  final pulumi.Input<List<String>?>? authorizedResourceIds,

  /// Should the alerts in this Metric Alert be auto resolved? Defaults to `false`.
  /// &gt; **Note:** `autoMitigationEnabled` and `throttling` are mutually exclusive and cannot both be set.
  final pulumi.Input<bool?>? autoMitigationEnabled,

  /// The resource URI over which log search query is to be run. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataSourceId,

  /// The description of the scheduled query rule.
  final pulumi.Input<String?>? description,

  /// Whether this scheduled query rule is enabled. Default is `true`.
  final pulumi.Input<bool?>? enabled,

  /// Frequency (in minutes) at which rule condition should be evaluated. Values must be between 5 and 1440 (inclusive).
  required final pulumi.Input<int> frequency,

  /// Specifies the Azure Region where the resource should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the scheduled query rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Log search query.
  required final pulumi.Input<String> query,

  /// The type of query results. Possible values are `ResultCount` and `Number`. Default is `ResultCount`. If set to `ResultCount`, `query` must include an `AggregatedValue` column of a numeric type, for example, `Heartbeat | summarize AggregatedValue = count() by bin(TimeGenerated, 5m)`.
  final pulumi.Input<String?>? queryType,

  /// The name of the resource group in which to create the scheduled query rule instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Severity of the alert. Possible values include: 0, 1, 2, 3, or 4.
  final pulumi.Input<int?>? severity,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Time (in minutes) for which Alerts should be throttled or suppressed. Values must be between 0 and 10000 (inclusive).
  final pulumi.Input<int?>? throttling,

  /// Time window for which data needs to be fetched for query (must be greater than or equal to `frequency`). Values must be between 5 and 2880 (inclusive).
  required final pulumi.Input<int> timeWindow,

  /// A `trigger` block as defined below.
  required final pulumi.Input<ScheduledQueryRulesAlertTrigger> trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<
            ScheduledQueryRulesAlertAction,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'authorizedResourceIds': ?authorizedResourceIds,
      'autoMitigationEnabled': ?autoMitigationEnabled,
      'dataSourceId': dataSourceId,
      'description': ?description,
      'enabled': ?enabled,
      'frequency': frequency,
      'location': ?location,
      'name': ?name,
      'query': query,
      'queryType': ?queryType,
      'resourceGroupName': resourceGroupName,
      'severity': ?severity,
      'tags': ?tags,
      'throttling': ?throttling,
      'timeWindow': timeWindow,
      'trigger':
          pulumi.Input.mapInputValue<
            ScheduledQueryRulesAlertTrigger,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        ScheduledQueryRulesAlertAction.fromMap,
      ),
      authorizedResourceIds: pulumi.decodeOptionalInput(
        map['authorizedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoMitigationEnabled: pulumi.decodeOptionalInput(
        map['autoMitigationEnabled'],
        pulumi.decodeBool,
      ),
      dataSourceId: pulumi.decodeInput(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeInt),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      queryType: pulumi.decodeOptionalInput(
        map['queryType'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptionalInput(map['severity'], pulumi.decodeInt),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throttling: pulumi.decodeOptionalInput(
        map['throttling'],
        pulumi.decodeInt,
      ),
      timeWindow: pulumi.decodeInput(map['timeWindow'], pulumi.decodeInt),
      trigger: pulumi.decodeObjectInput(
        map['trigger'],
        ScheduledQueryRulesAlertTrigger.fromMap,
      ),
    );
  }
}
