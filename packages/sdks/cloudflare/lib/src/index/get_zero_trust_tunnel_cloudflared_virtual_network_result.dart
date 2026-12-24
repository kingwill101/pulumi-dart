// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_virtual_network_filter.dart';

/// Result data returned by getZeroTrustTunnelCloudflaredVirtualNetwork.
class const GetZeroTrustTunnelCloudflaredVirtualNetworkResult({
  /// Cloudflare account ID
  final String? accountId,

  /// Optional remark describing the virtual network.
  final String? comment,

  /// Timestamp of when the resource was created.
  final String? createdAt,

  /// Timestamp of when the resource was deleted. If `null`, the resource has not been deleted.
  final String? deletedAt,
  final GetZeroTrustTunnelCloudflaredVirtualNetworkFilter? filter,

  /// UUID of the virtual network.
  final String? id,

  /// If `true`, this virtual network is the default for the account.
  final bool? isDefaultNetwork,

  /// A user-friendly name for the virtual network.
  final String? name,

  /// UUID of the virtual network.
  final String? virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'comment': ?comment,
      'createdAt': ?createdAt,
      'deletedAt': ?deletedAt,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'isDefaultNetwork': ?isDefaultNetwork,
      'name': ?name,
      'virtualNetworkId': ?virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deletedAt: pulumi.decodeOptional(map['deletedAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetZeroTrustTunnelCloudflaredVirtualNetworkFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefaultNetwork: pulumi.decodeOptional(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
