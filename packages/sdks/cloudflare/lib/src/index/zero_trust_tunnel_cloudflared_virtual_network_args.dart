// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_tunnel_cloudflared_virtual_network_zero_trust_tunnel_cloudflared_virtual_network_args_doc}
/// The set of arguments for ZeroTrustTunnelCloudflaredVirtualNetwork.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_tunnel_cloudflared_virtual_network_zero_trust_tunnel_cloudflared_virtual_network_args_doc}
class const ZeroTrustTunnelCloudflaredVirtualNetworkArgs({
  /// Cloudflare account ID
  required final pulumi.Input<String> accountId,

  /// Optional remark describing the virtual network.
  final pulumi.Input<String?>? comment,

  /// If `true`, this virtual network is the default for the account.
  final pulumi.Input<bool?>? isDefault,

  /// If `true`, this virtual network is the default for the account.
  final pulumi.Input<bool?>? isDefaultNetwork,

  /// A user-friendly name for the virtual network.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'comment': ?comment,
      'isDefault': ?isDefault,
      'isDefaultNetwork': ?isDefaultNetwork,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      isDefault: pulumi.decodeOptionalInput(
        map['isDefault'],
        pulumi.decodeBool,
      ),
      isDefaultNetwork: pulumi.decodeOptionalInput(
        map['isDefaultNetwork'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
