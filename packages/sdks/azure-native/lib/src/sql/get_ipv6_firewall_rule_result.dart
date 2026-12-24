// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIPv6FirewallRule.
class const GetIPv6FirewallRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The end IP address of the firewall rule. Must be IPv6 format. Must be greater than or equal to startIpv6Address.
  final String? endIPv6Address,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// The start IP address of the firewall rule. Must be IPv6 format.
  final String? startIPv6Address,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'endIPv6Address': ?endIPv6Address,
      'id': ?id,
      'name': ?name,
      'startIPv6Address': ?startIPv6Address,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      endIPv6Address: pulumi.decodeOptional(
        map['endIPv6Address'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startIPv6Address: pulumi.decodeOptional(
        map['startIPv6Address'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
