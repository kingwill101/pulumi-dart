// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInstanceProfile.
class const GetInstanceProfileResult({
  /// ARN.
  final String? arn,

  /// String representation of the date the instance profile was created.
  final String? createDate,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Path to the instance profile.
  final String? path,

  /// Role ARN associated with this instance profile.
  final String? roleArn,

  /// Role ID associated with this instance profile.
  final String? roleId,

  /// Role name associated with this instance profile.
  final String? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createDate': ?createDate,
      'id': ?id,
      'name': ?name,
      'path': ?path,
      'roleArn': ?roleArn,
      'roleId': ?roleId,
      'roleName': ?roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createDate: pulumi.decodeOptional(map['createDate'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      roleId: pulumi.decodeOptional(map['roleId'], pulumi.decodeString),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
    );
  }
}
