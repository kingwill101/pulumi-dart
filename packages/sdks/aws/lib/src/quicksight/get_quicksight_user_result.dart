// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getQuicksightUser.
class const GetQuicksightUserResult({
  /// Active status of user. When you create an Amazon QuickSight user that’s not an IAM user or an Active Directory user, that user is inactive until they sign in and provide a password.
  final bool? active,

  /// ARN for the user.
  final String? arn,
  final String? awsAccountId,

  /// Custom permissions profile associated with this user.
  final String? customPermissionsName,

  /// User's email address.
  final String? email,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Type of identity authentication used by the user.
  final String? identityType,
  final String? namespace,

  /// Principal ID of the user.
  final String? principalId,
  final String? region,
  final String? userName,

  /// Amazon QuickSight role for the user. Valid values are `READER` (read-only access to dashboards), `AUTHOR` (can create data sources, datasets, analyses, and dashboards), and `ADMIN` (an author who can also manage Amazon QuickSight settings).
  final String? userRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'active': ?active,
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'customPermissionsName': ?customPermissionsName,
      'email': ?email,
      'id': ?id,
      'identityType': ?identityType,
      'namespace': ?namespace,
      'principalId': ?principalId,
      'region': ?region,
      'userName': ?userName,
      'userRole': ?userRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      active: pulumi.decodeOptional(map['active'], pulumi.decodeBool),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptional(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      customPermissionsName: pulumi.decodeOptional(
        map['customPermissionsName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityType: pulumi.decodeOptional(
        map['identityType'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      principalId: pulumi.decodeOptional(
        map['principalId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
      userRole: pulumi.decodeOptional(map['userRole'], pulumi.decodeString),
    );
  }
}
