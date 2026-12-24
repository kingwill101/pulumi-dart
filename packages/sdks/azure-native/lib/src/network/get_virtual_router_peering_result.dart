// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualRouterPeering.
class const GetVirtualRouterPeeringResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Name of the virtual router peering that is unique within a virtual router.
  final String? name,

  /// Peer ASN.
  final double? peerAsn,

  /// Peer IP.
  final String? peerIp,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Peering type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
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
