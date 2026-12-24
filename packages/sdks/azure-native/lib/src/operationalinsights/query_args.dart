// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics_query_pack_query_properties_related.dart';

/// {@template pulumi_operationalinsights_query_args_doc}
/// The set of arguments for Query.
/// {@endtemplate}
/// {@macro pulumi_operationalinsights_query_args_doc}
class const QueryArgs({
  /// Body of the query.
  required final pulumi.Input<String> body,

  /// Description of the query.
  final pulumi.Input<String?>? description,

  /// Unique display name for your query within the Query Pack.
  required final pulumi.Input<String> displayName,

  /// The id of a specific query defined in the Log Analytics QueryPack
  final pulumi.Input<String?>? id,

  /// Additional properties that can be set for the query.
  final pulumi.Input<dynamic>? properties,

  /// The name of the Log Analytics QueryPack resource.
  required final pulumi.Input<String> queryPackName,

  /// The related metadata items for the function.
  final pulumi.Input<LogAnalyticsQueryPackQueryPropertiesRelated?>? related,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags associated with the query.
  final pulumi.Input<Map<String, List<String>>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': body,
      'description': ?description,
      'displayName': displayName,
      'id': ?id,
      'properties': ?properties,
      'queryPackName': queryPackName,
      'related':
          ?pulumi.Input.mapOptionalInputValue<
            LogAnalyticsQueryPackQueryPropertiesRelated,
            Map<String, dynamic>
          >(related, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      queryPackName: pulumi.decodeInput(
        map['queryPackName'],
        pulumi.decodeString,
      ),
      related: pulumi.decodeOptionalObjectInput(
        map['related'],
        LogAnalyticsQueryPackQueryPropertiesRelated.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
