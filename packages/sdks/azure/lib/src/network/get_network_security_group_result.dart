// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_security_group_security_rule.dart';

/// Result data returned by getNetworkSecurityGroup.
class const GetNetworkSecurityGroupResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The supported Azure location where the resource exists.
  final String? location,

  /// The name of the security rule.
  final String? name,
  final String? resourceGroupName,

  /// One or more `securityRule` blocks as defined below.
  final List<GetNetworkSecurityGroupSecurityRule>? securityRules,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'securityRules': ?switch (securityRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkSecurityGroupSecurityRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityRules: pulumi.decodeOptional(
        map['securityRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkSecurityGroupSecurityRule.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
