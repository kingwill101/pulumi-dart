// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getGraphQuery.
class const GetGraphQueryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The description of a graph query.
  final String? description,

  /// This will be used to handle Optimistic Concurrency. If not present, it will always overwrite the existing resource without checking conflict.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The location of the resource
  final String? location,

  /// The name of the resource
  final String? name,

  /// KQL query that will be graph.
  final String? query,

  /// Enum indicating a type of graph query.
  final String? resultKind,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Date and time in UTC of the last modification that was made to this graph query definition.
  final String? timeModified,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'query': ?query,
      'resultKind': ?resultKind,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeModified': ?timeModified,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      query: pulumi.decodeOptional(map['query'], pulumi.decodeString),
      resultKind: pulumi.decodeOptional(map['resultKind'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeModified: pulumi.decodeOptional(
        map['timeModified'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
