// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyInsightsLogAnalyticsWorkspace({
  /// The location of the Firewalls, that when matches this Log Analytics Workspace will be used to consume their logs.
  required final pulumi.Input<String> firewallLocation,

  /// The ID of the Log Analytics Workspace that the Firewalls associated with this Firewall Policy will send their logs to when their locations match the `firewallLocation`.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'firewallLocation': firewallLocation, 'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallLocation: pulumi.decodeInput(
        map['firewallLocation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
