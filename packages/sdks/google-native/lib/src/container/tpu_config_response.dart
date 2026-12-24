// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Cloud TPU.
class const TpuConfigResponse({
  /// Whether Cloud TPU integration is enabled or not.
  required final pulumi.Input<bool> enabled,

  /// IPv4 CIDR block reserved for Cloud TPU in the VPC.
  required final pulumi.Input<String> ipv4CidrBlock,

  /// Whether to use service networking for Cloud TPU or not.
  required final pulumi.Input<bool> useServiceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'ipv4CidrBlock': ipv4CidrBlock,
      'useServiceNetworking': useServiceNetworking,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      ipv4CidrBlock: pulumi.decodeInput(
        map['ipv4CidrBlock'],
        pulumi.decodeString,
      ),
      useServiceNetworking: pulumi.decodeInput(
        map['useServiceNetworking'],
        pulumi.decodeBool,
      ),
    );
  }
}
