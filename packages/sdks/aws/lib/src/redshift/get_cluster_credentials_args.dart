// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_redshift_get_cluster_credentials_get_cluster_credentials_args_doc}
/// Arguments for getClusterCredentials.
/// {@endtemplate}
/// {@macro pulumi_redshift_get_cluster_credentials_get_cluster_credentials_args_doc}
class const GetClusterCredentialsArgs({
  /// Create a database user with the name specified for the user named in `dbUser` if one does not exist.
  final pulumi.Input<bool?>? autoCreate,

  /// Unique identifier of the cluster that contains the database for which your are requesting credentials.
  required final pulumi.Input<String> clusterIdentifier,

  /// List of the names of existing database groups that the user named in `dbUser` will join for the current session, in addition to any group memberships for an existing user. If not specified, a new user is added only to `PUBLIC`.
  final pulumi.Input<List<String>?>? dbGroups,

  /// Name of a database that DbUser is authorized to log on to. If `dbName` is not specified, `dbUser` can log on to any existing database.
  final pulumi.Input<String?>? dbName,

  /// Name of a database user. If a user name matching `dbUser` exists in the database, the temporary user credentials have the same permissions as the  existing user. If `dbUser` doesn't exist in the database and `autoCreate` is `True`, a new user is created using the value for `dbUser` with `PUBLIC` permissions.  If a database user matching the value for `dbUser` doesn't exist and `not` is `False`, then the command succeeds but the connection attempt will fail because the user doesn't exist in the database.
  required final pulumi.Input<String> dbUser,

  /// The number of seconds until the returned temporary password expires. Valid values are between `900` and `3600`. Default value is `900`.
  final pulumi.Input<int?>? durationSeconds,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoCreate': ?autoCreate,
      'clusterIdentifier': clusterIdentifier,
      'dbGroups': ?dbGroups,
      'dbName': ?dbName,
      'dbUser': dbUser,
      'durationSeconds': ?durationSeconds,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoCreate: pulumi.decodeOptionalInput(
        map['autoCreate'],
        pulumi.decodeBool,
      ),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
      dbGroups: pulumi.decodeOptionalInput(
        map['dbGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      dbUser: pulumi.decodeInput(map['dbUser'], pulumi.decodeString),
      durationSeconds: pulumi.decodeOptionalInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
