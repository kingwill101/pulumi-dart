// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResolverEndpointIpAddress({
  /// IPv4 address in the subnet that you want to use for DNS queries.
  final pulumi.Input<String?>? ip,
  final pulumi.Input<String?>? ipId,

  /// IPv6 address in the subnet that you want to use for DNS queries.
  final pulumi.Input<String?>? ipv6,

  /// ID of the subnet that contains the IP address.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ip': ?ip,
      'ipId': ?ipId,
      'ipv6': ?ipv6,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ipId: pulumi.decodeOptionalInput(map['ipId'], pulumi.decodeString),
      ipv6: pulumi.decodeOptionalInput(map['ipv6'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
