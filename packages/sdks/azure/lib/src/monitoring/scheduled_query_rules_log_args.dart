// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_rules_log_criteria.dart';

/// {@template pulumi_monitoring_scheduled_query_rules_log_scheduled_query_rules_log_args_doc}
/// The set of arguments for ScheduledQueryRulesLog.
/// {@endtemplate}
/// {@macro pulumi_monitoring_scheduled_query_rules_log_scheduled_query_rules_log_args_doc}
class const ScheduledQueryRulesLogArgs({
  /// A list of IDs of Resources referred into query.
  final pulumi.Input<List<String>?>? authorizedResourceIds,

  /// A `criteria` block as defined below.
  required final pulumi.Input<ScheduledQueryRulesLogCriteria> criteria,

  /// The resource URI over which log search query is to be run. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataSourceId,

  /// The description of the scheduled query rule.
  final pulumi.Input<String?>? description,

  /// Whether this scheduled query rule is enabled. Default is `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the Azure Region where the resource should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the scheduled query rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the scheduled query rule instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedResourceIds': ?authorizedResourceIds,
      'criteria':
          pulumi.Input.mapInputValue<
            ScheduledQueryRulesLogCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'dataSourceId': dataSourceId,
      'description': ?description,
      'enabled': ?enabled,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedResourceIds: pulumi.decodeOptionalInput(
        map['authorizedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        ScheduledQueryRulesLogCriteria.fromMap,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
