// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamespaceIpFilterRule.
class const GetNamespaceIpFilterRuleResult({
  /// The IP Filter Action
  final String? action,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// IP Filter name
  final String? filterName,

  /// Resource Id
  final String? id,

  /// IP Mask
  final String? ipMask,

  /// Resource name
  final String? name,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'azureApiVersion': ?azureApiVersion,
      'filterName': ?filterName,
      'id': ?id,
      'ipMask': ?ipMask,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptional(map['action'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      filterName: pulumi.decodeOptional(map['filterName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipMask: pulumi.decodeOptional(map['ipMask'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
