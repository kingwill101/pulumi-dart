// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a mongo cluster firewall rule.
class const FirewallRulePropertiesResponse({
  /// The end IP address of the mongo cluster firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> endIpAddress,

  /// The provisioning state of the firewall rule.
  required final pulumi.Input<String> provisioningState,

  /// The start IP address of the mongo cluster firewall rule. Must be IPv4 format.
  required final pulumi.Input<String> startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endIpAddress': endIpAddress,
      'provisioningState': provisioningState,
      'startIpAddress': startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endIpAddress: pulumi.decodeInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      startIpAddress: pulumi.decodeInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
