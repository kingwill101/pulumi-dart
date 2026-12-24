// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workspace_private_endpoint_connection_connection.dart';

/// Result data returned by getWorkspacePrivateEndpointConnection.
class const GetWorkspacePrivateEndpointConnectionResult({
  /// A `connections` block as documented below.
  final List<GetWorkspacePrivateEndpointConnectionConnection>? connections,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource ID of the Private Endpoint.
  final String? privateEndpointId,

  /// The resource ID of the Databricks Workspace.
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections': ?switch (connections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetWorkspacePrivateEndpointConnectionConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'privateEndpointId': ?privateEndpointId,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptional(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkspacePrivateEndpointConnectionConnection.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      privateEndpointId: pulumi.decodeOptional(
        map['privateEndpointId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
