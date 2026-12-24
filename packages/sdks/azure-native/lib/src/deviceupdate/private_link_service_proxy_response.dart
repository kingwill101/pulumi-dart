// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_connectivity_information_response.dart';
import 'private_link_service_connection_state_response.dart';
import 'private_link_service_proxy_response_remote_private_endpoint_connection.dart';

/// Private link service proxy details.
class const PrivateLinkServiceProxyResponse({
  /// Group connectivity information.
  final pulumi.Input<List<GroupConnectivityInformationResponse>?>?
  groupConnectivityInformation,

  /// NRP resource ID.
  final pulumi.Input<String?>? id,

  /// Remote private endpoint connection details.
  final pulumi.Input<
    PrivateLinkServiceProxyResponseRemotePrivateEndpointConnection?
  >?
  remotePrivateEndpointConnection,

  /// Remote private link service connection state
  final pulumi.Input<PrivateLinkServiceConnectionStateResponse?>?
  remotePrivateLinkServiceConnectionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupConnectivityInformation':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupConnectivityInformationResponse>,
            List<Map<String, dynamic>>
          >(
            groupConnectivityInformation,
            (value) =>
                pulumi.Input.encodeList<
                  GroupConnectivityInformationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'remotePrivateEndpointConnection':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceProxyResponseRemotePrivateEndpointConnection,
            Map<String, dynamic>
          >(remotePrivateEndpointConnection, (value) => value.toMap()),
      'remotePrivateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(remotePrivateLinkServiceConnectionState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupConnectivityInformation: pulumi.decodeOptionalInput(
        map['groupConnectivityInformation'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupConnectivityInformationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      remotePrivateEndpointConnection: pulumi.decodeOptionalObjectInput(
        map['remotePrivateEndpointConnection'],
        PrivateLinkServiceProxyResponseRemotePrivateEndpointConnection.fromMap,
      ),
      remotePrivateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['remotePrivateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
    );
  }
}
