// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUser.
class const GetUserResult({
  final String? apiManagementName,

  /// The Email Address used for this User.
  final String? email,

  /// The First Name for the User.
  final String? firstName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Last Name for the User.
  final String? lastName,

  /// Any notes about this User.
  final String? note,
  final String? resourceGroupName,

  /// The current state of this User, for example `active`, `blocked` or `pending`.
  final String? state,
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementName': ?apiManagementName,
      'email': ?email,
      'firstName': ?firstName,
      'id': ?id,
      'lastName': ?lastName,
      'note': ?note,
      'resourceGroupName': ?resourceGroupName,
      'state': ?state,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementName: pulumi.decodeOptional(
        map['apiManagementName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      firstName: pulumi.decodeOptional(map['firstName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastName: pulumi.decodeOptional(map['lastName'], pulumi.decodeString),
      note: pulumi.decodeOptional(map['note'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
