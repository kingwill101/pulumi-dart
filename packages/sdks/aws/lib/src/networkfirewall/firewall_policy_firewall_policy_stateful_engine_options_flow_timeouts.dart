// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyFirewallPolicyStatefulEngineOptionsFlowTimeouts({
  /// Number of seconds that can pass without any TCP traffic sent through the firewall before the firewall determines that the connection is idle. After the idle timeout passes, data packets are dropped, however, the next TCP SYN packet is considered a new flow and is processed by the firewall. Clients or targets can use TCP keepalive packets to reset the idle timeout. Default value: `350`.
  final pulumi.Input<int?>? tcpIdleTimeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tcpIdleTimeoutSeconds': ?tcpIdleTimeoutSeconds};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tcpIdleTimeoutSeconds: pulumi.decodeOptionalInput(
        map['tcpIdleTimeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
