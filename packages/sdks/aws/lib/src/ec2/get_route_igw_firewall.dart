// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRouteIgwFirewall({
  /// ARN of the firewall.
  required final pulumi.Input<String> firewallArn,

  /// Status of the firewall: `active`, `pending` or `disabling`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'firewallArn': firewallArn, 'status': status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallArn: pulumi.decodeInput(map['firewallArn'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
