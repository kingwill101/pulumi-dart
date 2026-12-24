// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpokeGatewayIpRangeReservation({
  /// A block of IP address ranges used to allocate supporting infrastructure for this gateway—for example, 10.1.2.0/23. The IP address block must be a /23 range. This IP address block must not overlap with subnets in any spoke or peer network that the gateway can communicate with.
  required final pulumi.Input<String> ipRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipRange': ipRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
    );
  }
}
