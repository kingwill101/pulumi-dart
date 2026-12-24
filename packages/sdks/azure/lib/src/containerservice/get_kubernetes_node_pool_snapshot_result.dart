// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getKubernetesNodePoolSnapshot.
class const GetKubernetesNodePoolSnapshotResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? resourceGroupName,

  /// The ID of the source Node Pool.
  final String? sourceNodePoolId,
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'sourceNodePoolId': ?sourceNodePoolId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceNodePoolId: pulumi.decodeOptional(
        map['sourceNodePoolId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
