// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateConnectionReservedPublicIpConfig({
  /// (Output)
  /// Output only. The reserved public IPs.
  final pulumi.Input<List<String>?>? egressPublicIps,

  /// Optional. Number of static public IP addresses to reserve.
  final pulumi.Input<int?>? natIpsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressPublicIps': ?egressPublicIps,
      'natIpsCount': ?natIpsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressPublicIps: pulumi.decodeOptionalInput(
        map['egressPublicIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      natIpsCount: pulumi.decodeOptionalInput(
        map['natIpsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
