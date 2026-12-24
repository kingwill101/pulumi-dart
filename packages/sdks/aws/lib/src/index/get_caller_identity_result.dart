// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCallerIdentity.
class const GetCallerIdentityResult({
  /// AWS Account ID number of the account that owns or contains the calling entity.
  final String? accountId,

  /// ARN associated with the calling entity.
  final String? arn,

  /// Account ID number of the account that owns or contains the calling entity.
  final String? id,

  /// Unique identifier of the calling entity.
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'id': ?id,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
