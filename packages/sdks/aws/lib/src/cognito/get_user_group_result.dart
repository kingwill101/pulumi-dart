// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUserGroup.
class const GetUserGroupResult({
  /// Description of the user group.
  final String? description,

  /// A comma-delimited string concatenating `name` and `userPoolId`.
  final String? id,
  final String? name,

  /// Precedence of the user group.
  final int? precedence,
  final String? region,

  /// ARN of the IAM role to be associated with the user group.
  final String? roleArn,
  final String? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'precedence': ?precedence,
      'region': ?region,
      'roleArn': ?roleArn,
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      precedence: pulumi.decodeOptional(map['precedence'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      roleArn: pulumi.decodeOptional(map['roleArn'], pulumi.decodeString),
      userPoolId: pulumi.decodeOptional(map['userPoolId'], pulumi.decodeString),
    );
  }
}
