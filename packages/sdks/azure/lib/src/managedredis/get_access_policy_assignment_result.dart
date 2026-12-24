// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPolicyAssignment.
class const GetAccessPolicyAssignmentResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? managedRedisName,
  final String? objectId,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'managedRedisName': ?managedRedisName,
      'objectId': ?objectId,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedRedisName: pulumi.decodeOptional(
        map['managedRedisName'],
        pulumi.decodeString,
      ),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
