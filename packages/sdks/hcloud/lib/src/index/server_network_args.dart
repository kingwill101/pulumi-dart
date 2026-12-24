// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_server_network_server_network_args_doc}
/// The set of arguments for ServerNetwork.
/// {@endtemplate}
/// {@macro pulumi_index_server_network_server_network_args_doc}
class const ServerNetworkArgs({
  /// Additional IPs to assign to the Server.
  final pulumi.Input<List<String>?>? aliasIps,

  /// IP to assign to the Server.
  final pulumi.Input<String?>? ip,

  /// ID of the Network to attach the Server to. Using `subnetId` is preferred. Required if `subnetId` is not set. If `subnetId` or `ip` are not set, the Server will be attached to the last subnet (ordered by `ipRange`).
  final pulumi.Input<int?>? networkId,

  /// ID of the Server.
  required final pulumi.Input<int> serverId,

  /// ID of the Subnet to attach the Server to. Required if `networkId` is not set.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasIps': ?aliasIps,
      'ip': ?ip,
      'networkId': ?networkId,
      'serverId': serverId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasIps: pulumi.decodeOptionalInput(
        map['aliasIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      networkId: pulumi.decodeOptionalInput(map['networkId'], pulumi.decodeInt),
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeInt),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
