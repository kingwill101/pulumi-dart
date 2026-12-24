// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';

/// Workspaces resource specific properties.
class const WorkspaceResponseProperties({
  /// The list of private endpoint connections that are set up for this resource.
  required final pulumi.Input<List<PrivateEndpointConnectionResponse>>
  privateEndpointConnections,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Control permission for data plane traffic coming from public networks while private endpoint is enabled.
  required final pulumi.Input<String> publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': publicNetworkAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
