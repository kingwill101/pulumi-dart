// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_tunnel_cloudflared_virtual_networks_result.dart';

/// Result data returned by getZeroTrustTunnelCloudflaredVirtualNetworks.
class const GetZeroTrustTunnelCloudflaredVirtualNetworksInvokeResult({
  /// Cloudflare account ID
  final String? accountId,

  /// UUID of the virtual network.
  final String? id,

  /// If `true`, only include the default virtual network. If `false`, exclude the default virtual network. If empty, all virtual networks will be included.
  final bool? isDefault,

  /// If `true`, only include the default virtual network. If `false`, exclude the default virtual network. If empty, all virtual networks will be included.
  final bool? isDefaultNetwork,

  /// If `true`, only include deleted virtual networks. If `false`, exclude deleted virtual networks. If empty, all virtual networks will be included.
  final bool? isDeleted,

  /// Max items to fetch, default: 1000
  final int? maxItems,

  /// A user-friendly name for the virtual network.
  final String? name,

  /// The items returned by the data source
  final List<GetZeroTrustTunnelCloudflaredVirtualNetworksResult>? results,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'isDefault': ?isDefault,
      'isDefaultNetwork': ?isDefaultNetwork,
      'isDeleted': ?isDeleted,
      'maxItems': ?maxItems,
      'name': ?name,
      'results': ?switch (results) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustTunnelCloudflaredVirtualNetworksResult,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptional(map['isDefault'], pulumi.decodeBool),
      isDefaultNetwork: pulumi.decodeOptional(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      isDeleted: pulumi.decodeOptional(map['isDeleted'], pulumi.decodeBool),
      maxItems: pulumi.decodeOptional(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      results: pulumi.decodeOptional(
        map['results'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustTunnelCloudflaredVirtualNetworksResult.fromMap,
        ),
      ),
    );
  }
}
