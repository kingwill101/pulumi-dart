// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_details_response.dart';
import 'private_link_service_connection_response.dart';
import 'private_link_service_proxy_response.dart';

/// Remote private endpoint details.
class const RemotePrivateEndpointResponse({
  /// List of connection details.
  final pulumi.Input<List<ConnectionDetailsResponse>?>? connectionDetails,

  /// Remote endpoint resource ID.
  final pulumi.Input<String?>? id,

  /// Original resource ID needed by Microsoft.Network.
  final pulumi.Input<String?>? immutableResourceId,

  /// Original subscription ID needed by Microsoft.Network.
  final pulumi.Input<String?>? immutableSubscriptionId,

  /// ARM location of the remote private endpoint.
  final pulumi.Input<String?>? location,

  /// List of private link service connections that need manual approval.
  final pulumi.Input<List<PrivateLinkServiceConnectionResponse>?>?
  manualPrivateLinkServiceConnections,

  /// List of automatically approved private link service connections.
  final pulumi.Input<List<PrivateLinkServiceConnectionResponse>?>?
  privateLinkServiceConnections,

  /// List of private link service proxies.
  final pulumi.Input<List<PrivateLinkServiceProxyResponse>?>?
  privateLinkServiceProxies,

  /// Virtual network traffic tag.
  final pulumi.Input<String?>? vnetTrafficTag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            connectionDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'immutableResourceId': ?immutableResourceId,
      'immutableSubscriptionId': ?immutableSubscriptionId,
      'location': ?location,
      'manualPrivateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            manualPrivateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkServiceConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateLinkServiceConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privateLinkServiceProxies':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateLinkServiceProxyResponse>,
            List<Map<String, dynamic>>
          >(
            privateLinkServiceProxies,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateLinkServiceProxyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vnetTrafficTag': ?vnetTrafficTag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionDetails: pulumi.decodeOptionalInput(
        map['connectionDetails'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionDetailsResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      immutableResourceId: pulumi.decodeOptionalInput(
        map['immutableResourceId'],
        pulumi.decodeString,
      ),
      immutableSubscriptionId: pulumi.decodeOptionalInput(
        map['immutableSubscriptionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      manualPrivateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['manualPrivateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      privateLinkServiceConnections: pulumi.decodeOptionalInput(
        map['privateLinkServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceConnectionResponse.fromMap,
        ),
      ),
      privateLinkServiceProxies: pulumi.decodeOptionalInput(
        map['privateLinkServiceProxies'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateLinkServiceProxyResponse.fromMap,
        ),
      ),
      vnetTrafficTag: pulumi.decodeOptionalInput(
        map['vnetTrafficTag'],
        pulumi.decodeString,
      ),
    );
  }
}
