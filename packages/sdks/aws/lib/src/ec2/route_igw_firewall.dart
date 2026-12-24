// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RouteIgwFirewall({
  /// ARN of the firewall.
  final pulumi.Input<String?>? firewallArn,

  /// Status of the firewall: `active`, `pending` or `disabling`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'firewallArn': ?firewallArn, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallArn: pulumi.decodeOptionalInput(
        map['firewallArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
