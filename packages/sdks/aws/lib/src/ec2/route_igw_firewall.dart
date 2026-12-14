// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class RouteIgwFirewall {
  /// ARN of the firewall.
  final pulumi.Input<String?>? firewallArn;
  /// Status of the firewall: `active`, `pending` or `disabling`.
  final pulumi.Input<String?>? status;

  /// Creates a new [RouteIgwFirewall].
  /// [firewallArn] ARN of the firewall.
  /// [status] Status of the firewall: `active`, `pending` or `disabling`.
  const RouteIgwFirewall({
    this.firewallArn,
    this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallArn': ?firewallArn,
      'status': ?status,
    };
  }

  factory RouteIgwFirewall.fromMap(Map<String, dynamic> map) {
    return RouteIgwFirewall(
      firewallArn: (() { final guardedValue = map['firewallArn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      status: (() { final guardedValue = map['status']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
