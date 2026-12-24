// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for Cloud TPU.
class const TpuConfig({
  /// Whether Cloud TPU integration is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// IPv4 CIDR block reserved for Cloud TPU in the VPC.
  final pulumi.Input<String?>? ipv4CidrBlock,

  /// Whether to use service networking for Cloud TPU or not.
  final pulumi.Input<bool?>? useServiceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'ipv4CidrBlock': ?ipv4CidrBlock,
      'useServiceNetworking': ?useServiceNetworking,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      ipv4CidrBlock: pulumi.decodeOptionalInput(
        map['ipv4CidrBlock'],
        pulumi.decodeString,
      ),
      useServiceNetworking: pulumi.decodeOptionalInput(
        map['useServiceNetworking'],
        pulumi.decodeBool,
      ),
    );
  }
}
