// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_query_pack_query_properties_response_related.dart';
import 'system_data_response.dart';

/// Result data returned by getQuery.
class const GetQueryResult({
  /// Object Id of user creating the query.
  final String? author,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Body of the query.
  final String? body,

  /// Description of the query.
  final String? description,

  /// Unique display name for your query within the Query Pack.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Additional properties that can be set for the query.
  final dynamic properties,

  /// The related metadata items for the function.
  final LogAnalyticsQueryPackQueryPropertiesResponseRelated? related,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Tags associated with the query.
  final Map<String, List<String>>? tags,

  /// Creation Date for the Log Analytics Query, in ISO 8601 format.
  final String? timeCreated,

  /// Last modified date of the Log Analytics Query, in ISO 8601 format.
  final String? timeModified,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'author': ?author,
      'azureApiVersion': ?azureApiVersion,
      'body': ?body,
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'related': ?related?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeCreated': ?timeCreated,
      'timeModified': ?timeModified,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      author: pulumi.decodeOptional(map['author'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      body: pulumi.decodeOptional(map['body'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      related: pulumi.decodeNullableObject(
        map['related'],
        LogAnalyticsQueryPackQueryPropertiesResponseRelated.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      timeModified: pulumi.decodeOptional(
        map['timeModified'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
