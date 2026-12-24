// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCredentials.
class const GetCredentialsResult({
  final String? dbName,

  /// Temporary password that authorizes the user name returned by `dbUser` to log on to the database `dbName`.
  final String? dbPassword,

  /// A database user name that is authorized to log on to the database `dbName` using the password `dbPassword` . If the specified `dbUser` exists in the database, the new user name has the same database privileges as the user named in `dbUser` . By default, the user is added to PUBLIC. the user doesn't exist in the database.
  final String? dbUser,
  final int? durationSeconds,

  /// Date and time the password in `dbPassword` expires.
  final String? expiration,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final String? workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': ?dbName,
      'dbPassword': ?dbPassword,
      'dbUser': ?dbUser,
      'durationSeconds': ?durationSeconds,
      'expiration': ?expiration,
      'id': ?id,
      'region': ?region,
      'workgroupName': ?workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbName: pulumi.decodeOptional(map['dbName'], pulumi.decodeString),
      dbPassword: pulumi.decodeOptional(map['dbPassword'], pulumi.decodeString),
      dbUser: pulumi.decodeOptional(map['dbUser'], pulumi.decodeString),
      durationSeconds: pulumi.decodeOptional(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      expiration: pulumi.decodeOptional(map['expiration'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      workgroupName: pulumi.decodeOptional(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
