// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_entity_queries_properties_query_definitions.dart';

/// {@template pulumi_securityinsights_activity_custom_entity_query_args_doc}
/// The set of arguments for ActivityCustomEntityQuery.
/// {@endtemplate}
/// {@macro pulumi_securityinsights_activity_custom_entity_query_args_doc}
class const ActivityCustomEntityQueryArgs({
  /// The entity query content to display in timeline
  final pulumi.Input<String?>? content,

  /// The entity query description
  final pulumi.Input<String?>? description,

  /// Determines whether this activity is enabled or disabled.
  final pulumi.Input<bool?>? enabled,

  /// The query applied only to entities matching to all filters
  final pulumi.Input<Map<String, List<String>>?>? entitiesFilter,

  /// entity query ID
  final pulumi.Input<String?>? entityQueryId,

  /// The type of the query's source entity
  final pulumi.Input<dynamic>? inputEntityType,

  /// The kind of the entity query that supports put request.
  /// Expected value is 'Activity'.
  required final pulumi.Input<String> kind,

  /// The Activity query definitions
  final pulumi.Input<ActivityEntityQueriesPropertiesQueryDefinitions?>?
  queryDefinitions,

  /// List of the fields of the source entity that are required to run the query
  final pulumi.Input<List<List<String>>?>? requiredInputFieldsSets,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The template id this activity was created from
  final pulumi.Input<String?>? templateName,

  /// The entity query title
  final pulumi.Input<String?>? title,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'description': ?description,
      'enabled': ?enabled,
      'entitiesFilter': ?entitiesFilter,
      'entityQueryId': ?entityQueryId,
      'inputEntityType': ?inputEntityType,
      'kind': kind,
      'queryDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityEntityQueriesPropertiesQueryDefinitions,
            Map<String, dynamic>
          >(queryDefinitions, (value) => value.toMap()),
      'requiredInputFieldsSets': ?requiredInputFieldsSets,
      'resourceGroupName': resourceGroupName,
      'templateName': ?templateName,
      'title': ?title,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      entitiesFilter: pulumi.decodeOptionalInput(
        map['entitiesFilter'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      entityQueryId: pulumi.decodeOptionalInput(
        map['entityQueryId'],
        pulumi.decodeString,
      ),
      inputEntityType: pulumi.decodeOptionalInput(
        map['inputEntityType'],
        (value) => value,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      queryDefinitions: pulumi.decodeOptionalObjectInput(
        map['queryDefinitions'],
        ActivityEntityQueriesPropertiesQueryDefinitions.fromMap,
      ),
      requiredInputFieldsSets: pulumi.decodeOptionalInput(
        map['requiredInputFieldsSets'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
