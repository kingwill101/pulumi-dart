// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFirewallEndpointAssociation.
class const GetFirewallEndpointAssociationResult({
  /// Create time stamp
  final String? createTime,

  /// The URL of the FirewallEndpoint that is being associated.
  final String? firewallEndpoint,

  /// Optional. Labels as key value pairs
  final Map<String, String>? labels,

  /// name of resource
  final String? name,

  /// The URL of the network that is being associated.
  final String? network,

  /// Whether reconciling is in progress, recommended per https://google.aip.dev/128.
  final bool? reconciling,

  /// Current state of the association.
  final String? state,

  /// Optional. The URL of the TlsInspectionPolicy that is being associated.
  final String? tlsInspectionPolicy,

  /// Update time stamp
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'firewallEndpoint': ?firewallEndpoint,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'reconciling': ?reconciling,
      'state': ?state,
      'tlsInspectionPolicy': ?tlsInspectionPolicy,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      firewallEndpoint: pulumi.decodeOptional(
        map['firewallEndpoint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tlsInspectionPolicy: pulumi.decodeOptional(
        map['tlsInspectionPolicy'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
