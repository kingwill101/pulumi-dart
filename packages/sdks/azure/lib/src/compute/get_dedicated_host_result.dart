// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDedicatedHost.
class const GetDedicatedHostResult({
  final String? dedicatedHostGroupName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location where the Dedicated Host exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Dedicated Host.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dedicatedHostGroupName': ?dedicatedHostGroupName,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dedicatedHostGroupName: pulumi.decodeOptional(
        map['dedicatedHostGroupName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
