// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetRouteIgwFirewall {
  /// ARN of the firewall.
  final pulumi.Input<String> firewallArn;
  /// Status of the firewall: `active`, `pending` or `disabling`.
  final pulumi.Input<String> status;

  /// Creates a new [GetRouteIgwFirewall].
  /// [firewallArn] ARN of the firewall.
  /// [status] Status of the firewall: `active`, `pending` or `disabling`.
  const GetRouteIgwFirewall({
    required this.firewallArn,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallArn': firewallArn,
      'status': status,
    };
  }

  factory GetRouteIgwFirewall.fromMap(Map<String, dynamic> map) {
    return GetRouteIgwFirewall(
      firewallArn: pulumi.Input.fromValue(map['firewallArn'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
    );
  }
}
