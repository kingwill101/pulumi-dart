// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a Compute Engine forwarding rule.
class const ForwardingRuleInfoResponseNetworkmanagementV1beta1({
  /// Name of a Compute Engine forwarding rule.
  required final pulumi.Input<String> displayName,

  /// Port range defined in the forwarding rule that matches the test.
  required final pulumi.Input<String> matchedPortRange,

  /// Protocol defined in the forwarding rule that matches the test.
  required final pulumi.Input<String> matchedProtocol,

  /// Network URI. Only valid for Internal Load Balancer.
  required final pulumi.Input<String> networkUri,

  /// Target type of the forwarding rule.
  required final pulumi.Input<String> target,

  /// URI of a Compute Engine forwarding rule.
  required final pulumi.Input<String> uri,

  /// VIP of the forwarding rule.
  required final pulumi.Input<String> vip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'matchedPortRange': matchedPortRange,
      'matchedProtocol': matchedProtocol,
      'networkUri': networkUri,
      'target': target,
      'uri': uri,
      'vip': vip,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      matchedPortRange: pulumi.decodeInput(
        map['matchedPortRange'],
        pulumi.decodeString,
      ),
      matchedProtocol: pulumi.decodeInput(
        map['matchedProtocol'],
        pulumi.decodeString,
      ),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      target: pulumi.decodeInput(map['target'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      vip: pulumi.decodeInput(map['vip'], pulumi.decodeString),
    );
  }
}
