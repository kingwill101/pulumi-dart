// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getClusterCredentials.
class const GetClusterCredentialsResult({
  final bool? autoCreate,
  final String? clusterIdentifier,
  final List<String>? dbGroups,
  final String? dbName,

  /// Temporary password that authorizes the user name returned by `dbUser` to log on to the database `dbName`.
  final String? dbPassword,
  final String? dbUser,
  final int? durationSeconds,

  /// Date and time the password in `dbPassword` expires.
  final String? expiration,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCreate': ?autoCreate,
      'clusterIdentifier': ?clusterIdentifier,
      'dbGroups': ?dbGroups,
      'dbName': ?dbName,
      'dbPassword': ?dbPassword,
      'dbUser': ?dbUser,
      'durationSeconds': ?durationSeconds,
      'expiration': ?expiration,
      'id': ?id,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCreate: pulumi.decodeOptional(map['autoCreate'], pulumi.decodeBool),
      clusterIdentifier: pulumi.decodeOptional(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      dbGroups: pulumi.decodeOptional(
        map['dbGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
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
    );
  }
}
