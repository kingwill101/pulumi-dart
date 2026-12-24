// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_envelope_response_properties.dart';

/// Result data returned by listLogicAppWorkflowsConnections.
class const ListLogicAppWorkflowsConnectionsResult({
  /// The resource id.
  final String? id,

  /// The resource kind.
  final String? kind,

  /// The resource location.
  final String? location,

  /// Gets the resource name.
  final String? name,

  /// Additional workflow properties.
  final WorkflowEnvelopeResponseProperties? properties,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        WorkflowEnvelopeResponseProperties.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
