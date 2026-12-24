// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRedisFirewallRule.
class const GetRedisFirewallRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// highest IP address included in the range
  final String? endIP,

  /// resource ID (of the firewall rule)
  final String? id,

  /// name of the firewall rule
  final String? name,

  /// lowest IP address included in the range
  final String? startIP,

  /// type (of the firewall rule resource = 'Microsoft.Cache/redis/firewallRule')
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'endIP': ?endIP,
      'id': ?id,
      'name': ?name,
      'startIP': ?startIP,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      endIP: pulumi.decodeOptional(map['endIP'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startIP: pulumi.decodeOptional(map['startIP'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
