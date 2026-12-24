// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesOracleConnectionProperties({
  /// Authentication mode.
  /// Possible values:
  /// TLS
  /// MTLS
  final pulumi.Input<String?>? authenticationMode,

  /// Connect descriptor or Easy Connect Naming method used to connect to a
  /// database.
  final pulumi.Input<String?>? connectionString,

  /// Database instance id of database in Oracle Database @ Google Cloud.
  /// If gcpOracleDatabaseId is provided, connectionString must be empty.
  final pulumi.Input<String?>? gcpOracleDatabaseId,

  /// Input only. The password Oracle Goldengate uses in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The mode of the database connection session to be established by the data
  /// client.
  /// Possible values:
  /// DIRECT
  /// REDIRECT
  final pulumi.Input<String?>? sessionMode,

  /// The technology type.
  final pulumi.Input<String?>? technologyType,

  /// The username Oracle Goldengate uses to connect.
  final pulumi.Input<String?>? username,

  /// The wallet contents Oracle Goldengate uses to make connections to a
  /// database.
  final pulumi.Input<String?>? walletFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMode': ?authenticationMode,
      'connectionString': ?connectionString,
      'gcpOracleDatabaseId': ?gcpOracleDatabaseId,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'sessionMode': ?sessionMode,
      'technologyType': ?technologyType,
      'username': ?username,
      'walletFile': ?walletFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMode: pulumi.decodeOptionalInput(
        map['authenticationMode'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptionalInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      gcpOracleDatabaseId: pulumi.decodeOptionalInput(
        map['gcpOracleDatabaseId'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSecretVersion: pulumi.decodeOptionalInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      sessionMode: pulumi.decodeOptionalInput(
        map['sessionMode'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      walletFile: pulumi.decodeOptionalInput(
        map['walletFile'],
        pulumi.decodeString,
      ),
    );
  }
}
