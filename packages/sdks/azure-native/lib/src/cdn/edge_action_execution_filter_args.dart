// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cdn_edge_action_execution_filter_args_doc}
/// The set of arguments for EdgeActionExecutionFilter.
/// {@endtemplate}
/// {@macro pulumi_cdn_edge_action_execution_filter_args_doc}
class const EdgeActionExecutionFilterArgs({
  /// The name of the Edge Action
  required final pulumi.Input<String> edgeActionName,

  /// The name of the execution filter
  final pulumi.Input<String?>? executionFilter,

  /// Custom Header Key associated with the execution filter
  required final pulumi.Input<String> executionFilterIdentifierHeaderName,

  /// Custom Header Value associated with the execution filter
  required final pulumi.Input<String> executionFilterIdentifierHeaderValue,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The referenced versionId of the edgeaction version
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeActionName': edgeActionName,
      'executionFilter': ?executionFilter,
      'executionFilterIdentifierHeaderName':
          executionFilterIdentifierHeaderName,
      'executionFilterIdentifierHeaderValue':
          executionFilterIdentifierHeaderValue,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeActionName: pulumi.decodeInput(
        map['edgeActionName'],
        pulumi.decodeString,
      ),
      executionFilter: pulumi.decodeOptionalInput(
        map['executionFilter'],
        pulumi.decodeString,
      ),
      executionFilterIdentifierHeaderName: pulumi.decodeInput(
        map['executionFilterIdentifierHeaderName'],
        pulumi.decodeString,
      ),
      executionFilterIdentifierHeaderValue: pulumi.decodeInput(
        map['executionFilterIdentifierHeaderValue'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
