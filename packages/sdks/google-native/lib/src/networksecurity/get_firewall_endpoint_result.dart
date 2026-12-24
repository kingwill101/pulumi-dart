// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFirewallEndpoint.
class const GetFirewallEndpointResult({
  /// List of networks that are associated with this endpoint in the local zone. This is a projection of the FirewallEndpointAssociations pointing at this endpoint. A network will only appear in this list after traffic routing is fully configured. Format: projects/{project}/global/networks/{name}.
  final List<String>? associatedNetworks,

  /// Optional. Project to bill on endpoint uptime usage.
  final String? billingProjectId,

  /// Create time stamp
  final String? createTime,

  /// Optional. Description of the firewall endpoint. Max length 2048 characters.
  final String? description,

  /// Optional. Labels as key value pairs
  final Map<String, String>? labels,

  /// name of resource
  final String? name,

  /// Whether reconciling is in progress, recommended per https://google.aip.dev/128.
  final bool? reconciling,

  /// Current state of the endpoint.
  final String? state,

  /// Update time stamp
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedNetworks': ?associatedNetworks,
      'billingProjectId': ?billingProjectId,
      'createTime': ?createTime,
      'description': ?description,
      'labels': ?labels,
      'name': ?name,
      'reconciling': ?reconciling,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedNetworks: pulumi.decodeOptional(
        map['associatedNetworks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      billingProjectId: pulumi.decodeOptional(
        map['billingProjectId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
