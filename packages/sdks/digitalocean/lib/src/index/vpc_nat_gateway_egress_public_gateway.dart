// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcNatGatewayEgressPublicGateway({
  /// IPv4 address. On create, set this to an unassigned BYOIP on the account in the same region. When omitted, a system-allocated reserved IP is provisioned.
  final pulumi.Input<String?>? ipv4,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4': ?ipv4};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4: pulumi.decodeOptionalInput(map['ipv4'], pulumi.decodeString),
    );
  }
}
