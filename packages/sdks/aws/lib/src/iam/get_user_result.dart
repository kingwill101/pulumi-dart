// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUser.
class const GetUserResult({
  /// ARN assigned by AWS for this user.
  final String? arn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Path in which this user was created.
  final String? path,

  /// The ARN of the policy that is used to set the permissions boundary for the user.
  final String? permissionsBoundary,

  /// Map of key-value pairs associated with the user.
  final Map<String, String>? tags,

  /// Unique ID assigned by AWS for this user.
  final String? userId,

  /// Name associated to this User
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'id': ?id,
      'path': ?path,
      'permissionsBoundary': ?permissionsBoundary,
      'tags': ?tags,
      'userId': ?userId,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      permissionsBoundary: pulumi.decodeOptional(
        map['permissionsBoundary'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
