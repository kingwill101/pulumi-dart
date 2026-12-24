// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getVirtualNetworkRule.
class const GetVirtualNetworkRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource identifier.
  final String? id,

  /// The resource name.
  final String? name,

  /// The resource identifier for the subnet.
  final String? subnetId,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'name': ?name,
      'subnetId': ?subnetId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
