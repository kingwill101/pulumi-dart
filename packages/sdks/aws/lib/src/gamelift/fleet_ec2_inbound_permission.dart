// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetEc2InboundPermission({
  /// Starting value for a range of allowed port numbers.
  required final pulumi.Input<int> fromPort,

  /// Range of allowed IP addresses expressed in CIDR notationE.g., `000.000.000.000/[subnet mask]` or `0.0.0.0/[subnet mask]`.
  required final pulumi.Input<String> ipRange,

  /// Network communication protocol used by the fleetE.g., `TCP` or `UDP`
  required final pulumi.Input<String> protocol,

  /// Ending value for a range of allowed port numbers. Port numbers are end-inclusive. This value must be higher than `fromPort`.
  required final pulumi.Input<int> toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fromPort': fromPort,
      'ipRange': ipRange,
      'protocol': protocol,
      'toPort': toPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      ipRange: pulumi.decodeInput(map['ipRange'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      toPort: pulumi.decodeInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
