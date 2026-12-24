// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_zero_trust_tunnel_cloudflared_virtual_networks_get_zero_trust_tunnel_cloudflared_virtual_networks_args_doc}
/// Arguments for getZeroTrustTunnelCloudflaredVirtualNetworks.
/// {@endtemplate}
/// {@macro pulumi_index_get_zero_trust_tunnel_cloudflared_virtual_networks_get_zero_trust_tunnel_cloudflared_virtual_networks_args_doc}
class const GetZeroTrustTunnelCloudflaredVirtualNetworksArgs({
  /// Cloudflare account ID
  final pulumi.Input<String?>? accountId,

  /// UUID of the virtual network.
  final pulumi.Input<String?>? id,

  /// If `true`, only include the default virtual network. If `false`, exclude the default virtual network. If empty, all virtual networks will be included.
  final pulumi.Input<bool?>? isDefault,

  /// If `true`, only include the default virtual network. If `false`, exclude the default virtual network. If empty, all virtual networks will be included.
  final pulumi.Input<bool?>? isDefaultNetwork,

  /// If `true`, only include deleted virtual networks. If `false`, exclude deleted virtual networks. If empty, all virtual networks will be included.
  final pulumi.Input<bool?>? isDeleted,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// A user-friendly name for the virtual network.
  final pulumi.Input<String?>? name,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      isDefaultNetwork: pulumi.decodeOptionalInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeBool,
      ),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
