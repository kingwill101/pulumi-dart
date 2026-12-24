// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_users_user.dart';

/// Result data returned by getUsers.
class const GetUsersResult({
  final String? identityStoreId,

  /// Region of the address.
  final String? region,

  /// List of Identity Store Users
  final List<GetUsersUser>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityStoreId': ?identityStoreId,
      'region': ?region,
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
      identityStoreId: pulumi.decodeOptional(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeObjectList(value, GetUsersUser.fromMap),
      ),
    );
  }
}
