// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_scheduled_query_rules_log_criteria.dart';

/// Result data returned by getScheduledQueryRulesLog.
class const GetScheduledQueryRulesLogResult({
  /// A list of IDs of Resources referred into query.
  final List<String>? authorizedResourceIds,

  /// A `criteria` block as defined below.
  final List<GetScheduledQueryRulesLogCriteria>? criterias,

  /// The resource URI over which log search query is to be run.
  final String? dataSourceId,

  /// The description of the scheduled query rule.
  final String? description,

  /// Whether this scheduled query rule is enabled.
  final bool? enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Specifies the Azure Region where the resource should exist.
  final String? location,

  /// Name of the dimension.
  final String? name,
  final String? resourceGroupName,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedResourceIds': ?authorizedResourceIds,
      'criterias': ?switch (criterias) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetScheduledQueryRulesLogCriteria,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'dataSourceId': ?dataSourceId,
      'description': ?description,
      'enabled': ?enabled,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedResourceIds: pulumi.decodeOptional(
        map['authorizedResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      criterias: pulumi.decodeOptional(
        map['criterias'],
        (value) => pulumi.decodeObjectList(
          value,
          GetScheduledQueryRulesLogCriteria.fromMap,
        ),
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
