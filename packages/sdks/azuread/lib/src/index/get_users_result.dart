// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_users_user.dart';

/// Result data returned by getUsers.
class const GetUsersResult({
  /// The employee identifiers assigned to the users by the organisation.
  final List<String>? employeeIds,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? ignoreMissing,

  /// The email aliases of the users.
  final List<String>? mailNicknames,

  /// The SMTP email addresses of the users.
  final List<String>? mails,

  /// The object IDs of the users.
  final List<String>? objectIds,
  final bool? returnAll,

  /// The user principal names (UPNs) of the users.
  final List<String>? userPrincipalNames,

  /// A list of users. Each `user` object provides the attributes documented below.
  final List<GetUsersUser>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'employeeIds': ?employeeIds,
      'id': ?id,
      'ignoreMissing': ?ignoreMissing,
      'mailNicknames': ?mailNicknames,
      'mails': ?mails,
      'objectIds': ?objectIds,
      'returnAll': ?returnAll,
      'userPrincipalNames': ?userPrincipalNames,
      'users': ?switch (users) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUsersUser, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      employeeIds: pulumi.decodeOptional(
        map['employeeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ignoreMissing: pulumi.decodeOptional(
        map['ignoreMissing'],
        pulumi.decodeBool,
      ),
      mailNicknames: pulumi.decodeOptional(
        map['mailNicknames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mails: pulumi.decodeOptional(
        map['mails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectIds: pulumi.decodeOptional(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      returnAll: pulumi.decodeOptional(map['returnAll'], pulumi.decodeBool),
      userPrincipalNames: pulumi.decodeOptional(
        map['userPrincipalNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeObjectList(value, GetUsersUser.fromMap),
      ),
    );
  }
}
