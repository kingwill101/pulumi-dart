// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_rdns_rdns_args_doc}
/// The set of arguments for Rdns.
/// {@endtemplate}
/// {@macro pulumi_index_rdns_rdns_args_doc}
class const RdnsArgs({
  /// Domain name `ipAddress` should point to.
  required final pulumi.Input<String> dnsPtr,

  /// ID of the Floating IP the `ipAddress` belongs to.
  final pulumi.Input<int?>? floatingIpId,

  /// IP address that should point to `dnsPtr`.
  required final pulumi.Input<String> ipAddress,

  /// ID of the Load Balancer the `ipAddress` belongs to.
  final pulumi.Input<int?>? loadBalancerId,

  /// ID of the Primary IP the `ipAddress` belongs to.
  final pulumi.Input<int?>? primaryIpId,

  /// ID of the Server the `ipAddress` belongs to.
  final pulumi.Input<int?>? serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsPtr': dnsPtr,
      'floatingIpId': ?floatingIpId,
      'ipAddress': ipAddress,
      'loadBalancerId': ?loadBalancerId,
      'primaryIpId': ?primaryIpId,
      'serverId': ?serverId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsPtr: pulumi.decodeInput(map['dnsPtr'], pulumi.decodeString),
      floatingIpId: pulumi.decodeOptionalInput(
        map['floatingIpId'],
        pulumi.decodeInt,
      ),
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      loadBalancerId: pulumi.decodeOptionalInput(
        map['loadBalancerId'],
        pulumi.decodeInt,
      ),
      primaryIpId: pulumi.decodeOptionalInput(
        map['primaryIpId'],
        pulumi.decodeInt,
      ),
      serverId: pulumi.decodeOptionalInput(map['serverId'], pulumi.decodeInt),
    );
  }
}
