// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InboundIpRule({
  /// Action to perform based on the match or no match of the IpMask.
  final pulumi.Input<dynamic>? action,

  /// IP Address in CIDR notation e.g., 10.0.0.0/8.
  final pulumi.Input<String?>? ipMask,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'ipMask': ?ipMask};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      ipMask: pulumi.decodeOptionalInput(map['ipMask'], pulumi.decodeString),
    );
  }
}
