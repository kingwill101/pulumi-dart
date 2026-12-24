// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getUser.
class const GetUserAlloydbV1alphaResult({
  /// Optional. List of database roles this user has. The database role strings are subject to the PostgreSQL naming conventions.
  final List<String>? databaseRoles,

  /// Name of the resource in the form of projects/{project}/locations/{location}/cluster/{cluster}/users/{user}.
  final String? name,

  /// Input only. Password for the user.
  final String? password,

  /// Optional. Type of this user.
  final String? userType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseRoles': ?databaseRoles,
      'name': ?name,
      'password': ?password,
      'userType': ?userType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseRoles: pulumi.decodeOptional(
        map['databaseRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      userType: pulumi.decodeOptional(map['userType'], pulumi.decodeString),
    );
  }
}
