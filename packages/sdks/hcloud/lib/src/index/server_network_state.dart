// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ServerNetwork resources.
class const ServerNetworkState({
  /// Additional IPs to assign to the Server.
  final pulumi.Input<List<String>?>? aliasIps,

  /// IP to assign to the Server.
  final pulumi.Input<String?>? ip,

  /// MAC address of the Server on the Network.
  final pulumi.Input<String?>? macAddress,

  /// ID of the Network to attach the Server to. Using `subnetId` is preferred. Required if `subnetId` is not set. If `subnetId` or `ip` are not set, the Server will be attached to the last subnet (ordered by `ipRange`).
  final pulumi.Input<int?>? networkId,

  /// ID of the Server.
  final pulumi.Input<int?>? serverId,

  /// ID of the Subnet to attach the Server to. Required if `networkId` is not set.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasIps': ?aliasIps,
      'ip': ?ip,
      'macAddress': ?macAddress,
      'networkId': ?networkId,
      'serverId': ?serverId,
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
      macAddress: pulumi.decodeOptionalInput(
        map['macAddress'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeOptionalInput(map['networkId'], pulumi.decodeInt),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
