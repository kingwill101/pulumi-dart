// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_postgresql_connection_properties_additional_attribute.dart';

class const GoldengateConnectionPropertiesPostgresqlConnectionProperties({
  /// An array of name-value pair attribute entries.
  /// Used as additional parameters in connection string.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      GoldengateConnectionPropertiesPostgresqlConnectionPropertiesAdditionalAttribute
    >?
  >?
  additionalAttributes,

  /// The name of the database.
  final pulumi.Input<String?>? database,

  /// The OCID of the database system being referenced.
  final pulumi.Input<String?>? dbSystemId,

  /// The name or address of a host.
  final pulumi.Input<String?>? host,

  /// Input only. The password Oracle Goldengate uses for PostgreSQL connection in plain
  /// text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses for PostgreSQL connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The port of an endpoint usually specified for a connection.
  final pulumi.Input<int?>? port,

  /// Security protocol for PostgreSQL.
  /// Possible values:
  /// PLAIN
  /// TLS
  /// MTLS
  final pulumi.Input<String?>? securityProtocol,

  /// The certificate of the trusted certificate authorities
  /// (Trusted CA) for PostgreSQL.
  final pulumi.Input<String?>? sslCaFile,

  /// The certificate of the PostgreSQL server.
  final pulumi.Input<String?>? sslCertFile,

  /// The list of certificates revoked by the trusted
  /// certificate authorities (Trusted CA).
  final pulumi.Input<String?>? sslCrlFile,

  /// The private key of the PostgreSQL server.
  final pulumi.Input<String?>? sslKeyFile,

  /// SSL modes for PostgreSQL.
  /// Possible values:
  /// PREFER
  /// REQUIRE
  /// VERIFY_CA
  /// VERIFY_FULL
  final pulumi.Input<String?>? sslMode,

  /// The technology type of PostgresqlConnection.
  final pulumi.Input<String?>? technologyType,

  /// The username Oracle Goldengate uses to connect the associated system of
  /// the given technology.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoldengateConnectionPropertiesPostgresqlConnectionPropertiesAdditionalAttribute
            >,
            List<Map<String, dynamic>>
          >(
            additionalAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateConnectionPropertiesPostgresqlConnectionPropertiesAdditionalAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'database': ?database,
      'dbSystemId': ?dbSystemId,
      'host': ?host,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'port': ?port,
      'securityProtocol': ?securityProtocol,
      'sslCaFile': ?sslCaFile,
      'sslCertFile': ?sslCertFile,
      'sslCrlFile': ?sslCrlFile,
      'sslKeyFile': ?sslKeyFile,
      'sslMode': ?sslMode,
      'technologyType': ?technologyType,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalAttributes: pulumi.decodeOptionalInput(
        map['additionalAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoldengateConnectionPropertiesPostgresqlConnectionPropertiesAdditionalAttribute
              .fromMap,
        ),
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      dbSystemId: pulumi.decodeOptionalInput(
        map['dbSystemId'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSecretVersion: pulumi.decodeOptionalInput(
        map['passwordSecretVersion'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      securityProtocol: pulumi.decodeOptionalInput(
        map['securityProtocol'],
        pulumi.decodeString,
      ),
      sslCaFile: pulumi.decodeOptionalInput(
        map['sslCaFile'],
        pulumi.decodeString,
      ),
      sslCertFile: pulumi.decodeOptionalInput(
        map['sslCertFile'],
        pulumi.decodeString,
      ),
      sslCrlFile: pulumi.decodeOptionalInput(
        map['sslCrlFile'],
        pulumi.decodeString,
      ),
      sslKeyFile: pulumi.decodeOptionalInput(
        map['sslKeyFile'],
        pulumi.decodeString,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], pulumi.decodeString),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
