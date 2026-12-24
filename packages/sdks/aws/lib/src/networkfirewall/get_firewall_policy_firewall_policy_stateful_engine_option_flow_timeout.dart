// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout({
  /// Number of seconds that can pass without any TCP traffic sent through the firewall before the firewall determines that the connection is idle.
  required final pulumi.Input<int> tcpIdleTimeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tcpIdleTimeoutSeconds': tcpIdleTimeoutSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tcpIdleTimeoutSeconds: pulumi.decodeInput(
        map['tcpIdleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
