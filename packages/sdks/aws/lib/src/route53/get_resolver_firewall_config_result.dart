// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverFirewallConfig.
class const GetResolverFirewallConfigResult({
  /// Determines how DNS Firewall operates during failures, for example when all traffic that is sent to DNS Firewall fails to receive a reply.
  final String? firewallFailOpen,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Amazon Web Services account ID of the owner of the VPC that this firewall configuration applies to.
  final String? ownerId,
  final String? region,
  final String? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewallFailOpen': ?firewallFailOpen,
      'id': ?id,
      'ownerId': ?ownerId,
      'region': ?region,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewallFailOpen: pulumi.decodeOptional(
        map['firewallFailOpen'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
    );
  }
}
