// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Result data returned by getVirtualHubBgpConnection.
class const GetVirtualHubBgpConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The current state of the VirtualHub to Peer.
  final String? connectionState,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// The reference to the HubVirtualNetworkConnection resource.
  final SubResourceResponse? hubVirtualNetworkConnection,

  /// Resource ID.
  final String? id,

  /// Name of the connection.
  final String? name,

  /// Peer ASN.
  final double? peerAsn,

  /// Peer IP.
  final String? peerIp,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Connection type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectionState': ?connectionState,
      'etag': ?etag,
      'hubVirtualNetworkConnection': ?hubVirtualNetworkConnection?.toMap(),
      'id': ?id,
      'name': ?name,
      'peerAsn': ?peerAsn,
      'peerIp': ?peerIp,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionState: pulumi.decodeOptional(
        map['connectionState'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hubVirtualNetworkConnection: pulumi.decodeNullableObject(
        map['hubVirtualNetworkConnection'],
        SubResourceResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeOptional(map['peerAsn'], pulumi.decodeNumber),
      peerIp: pulumi.decodeOptional(map['peerIp'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
