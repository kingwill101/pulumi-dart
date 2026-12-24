// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a HorizonDB firewall rule.
class const HorizonDbFirewallRuleProperties({
  /// The description of the HorizonDB firewall rule.
  final pulumi.Input<String?>? description,

  /// The end IP address of the firewall rule (IPv4).
  required final pulumi.Input<String> endIpAddress,

  /// The start IP address of the firewall rule (IPv4).
  required final pulumi.Input<String> startIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endIpAddress': endIpAddress,
      'startIpAddress': startIpAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endIpAddress: pulumi.decodeInput(
        map['endIpAddress'],
        pulumi.decodeString,
      ),
      startIpAddress: pulumi.decodeInput(
        map['startIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
