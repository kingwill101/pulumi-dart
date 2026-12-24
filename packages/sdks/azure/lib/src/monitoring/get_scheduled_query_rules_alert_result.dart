// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_scheduled_query_rules_alert_action.dart';
import 'get_scheduled_query_rules_alert_trigger.dart';

/// Result data returned by getScheduledQueryRulesAlert.
class const GetScheduledQueryRulesAlertResult({
  /// supports the following:
  final List<GetScheduledQueryRulesAlertAction>? actions,

  /// The list of Resource IDs referred into query.
  final List<String>? authorizedResourceIds,

  /// The resource URI over which log search query is to be run.
  final String? dataSourceId,

  /// The description of the scheduled query rule.
  final String? description,

  /// Whether this scheduled query rule is enabled.
  final bool? enabled,

  /// Frequency at which rule condition should be evaluated.
  final int? frequency,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies the Azure Region where the resource should exist.
  final String? location,
  final String? name,

  /// Log search query.
  final String? query,

  /// The type of query results.
  final String? queryType,
  final String? resourceGroupName,

  /// Severity of the alert.
  final int? severity,
  final Map<String, String>? tags,

  /// Time for which alerts should be throttled or suppressed.
  final int? throttling,

  /// Time window for which data needs to be fetched for query.
  final int? timeWindow,

  /// A `trigger` block as defined below.
  final List<GetScheduledQueryRulesAlertTrigger>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?switch (actions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetScheduledQueryRulesAlertAction,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'authorizedResourceIds': ?authorizedResourceIds,
      'dataSourceId': ?dataSourceId,
      'description': ?description,
      'enabled': ?enabled,
      'frequency': ?frequency,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'query': ?query,
      'queryType': ?queryType,
      'resourceGroupName': ?resourceGroupName,
      'severity': ?severity,
      'tags': ?tags,
      'throttling': ?throttling,
      'timeWindow': ?timeWindow,
      'triggers': ?switch (triggers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetScheduledQueryRulesAlertTrigger,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetScheduledQueryRulesAlertAction.fromMap,
        ),
      ),
      authorizedResourceIds: pulumi.decodeOptional(
        map['authorizedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataSourceId: pulumi.decodeOptional(
        map['dataSourceId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptional(map['query'], pulumi.decodeString),
      queryType: pulumi.decodeOptional(map['queryType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeOptional(map['severity'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throttling: pulumi.decodeOptional(map['throttling'], pulumi.decodeInt),
      timeWindow: pulumi.decodeOptional(map['timeWindow'], pulumi.decodeInt),
      triggers: pulumi.decodeOptional(
        map['triggers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetScheduledQueryRulesAlertTrigger.fromMap,
        ),
      ),
    );
  }
}
