// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_entity_queries_properties_response_query_definitions.dart';
import 'system_data_response.dart';

/// Result data returned by getActivityCustomEntityQuery.
class const GetActivityCustomEntityQueryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The entity query content to display in timeline
  final String? content,

  /// The time the activity was created
  final String? createdTimeUtc,

  /// The entity query description
  final String? description,

  /// Determines whether this activity is enabled or disabled.
  final bool? enabled,

  /// The query applied only to entities matching to all filters
  final Map<String, List<String>>? entitiesFilter,

  /// Etag of the azure resource
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The type of the query's source entity
  final String? inputEntityType,

  /// The kind of the entity query
  /// Expected value is 'Activity'.
  final String? kind,

  /// The last time the activity was updated
  final String? lastModifiedTimeUtc,

  /// The name of the resource
  final String? name,

  /// The Activity query definitions
  final ActivityEntityQueriesPropertiesResponseQueryDefinitions?
  queryDefinitions,

  /// List of the fields of the source entity that are required to run the query
  final List<List<String>>? requiredInputFieldsSets,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The template id this activity was created from
  final String? templateName,

  /// The entity query title
  final String? title,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'content': ?content,
      'createdTimeUtc': ?createdTimeUtc,
      'description': ?description,
      'enabled': ?enabled,
      'entitiesFilter': ?entitiesFilter,
      'etag': ?etag,
      'id': ?id,
      'inputEntityType': ?inputEntityType,
      'kind': ?kind,
      'lastModifiedTimeUtc': ?lastModifiedTimeUtc,
      'name': ?name,
      'queryDefinitions': ?queryDefinitions?.toMap(),
      'requiredInputFieldsSets': ?requiredInputFieldsSets,
      'systemData': ?systemData?.toMap(),
      'templateName': ?templateName,
      'title': ?title,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptional(map['content'], pulumi.decodeString),
      createdTimeUtc: pulumi.decodeOptional(
        map['createdTimeUtc'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      entitiesFilter: pulumi.decodeOptional(
        map['entitiesFilter'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inputEntityType: pulumi.decodeOptional(
        map['inputEntityType'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      lastModifiedTimeUtc: pulumi.decodeOptional(
        map['lastModifiedTimeUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      queryDefinitions: pulumi.decodeNullableObject(
        map['queryDefinitions'],
        ActivityEntityQueriesPropertiesResponseQueryDefinitions.fromMap,
      ),
      requiredInputFieldsSets: pulumi.decodeOptional(
        map['requiredInputFieldsSets'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      templateName: pulumi.decodeOptional(
        map['templateName'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
