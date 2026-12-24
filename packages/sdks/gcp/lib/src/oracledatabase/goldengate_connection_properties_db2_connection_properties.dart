// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_db2_connection_properties_additional_attribute.dart';

class const GoldengateConnectionPropertiesDb2ConnectionProperties({
  /// An array of name-value pair attribute entries.
  /// Used as additional parameters in connection string.
  final pulumi.Input<
    List<
      GoldengateConnectionPropertiesDb2ConnectionPropertiesAdditionalAttribute
    >?
  >?
  additionalAttributes,

  /// The name of the database.
  final pulumi.Input<String?>? database,

  /// The name or address of a host.
  final pulumi.Input<String?>? host,

  /// Input only. The password Oracle Goldengate uses for Db2 connection in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses for Db2 connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The port of an endpoint usually specified for a connection.
  final pulumi.Input<int?>? port,

  /// Security protocol for the DB2 database.
  /// Possible values:
  /// PLAIN
  /// TLS
  final pulumi.Input<String?>? securityProtocol,

  /// The keystash file which contains the encrypted password to
  /// the key database file. Not supported for IBM Db2 for i.
  final pulumi.Input<String?>? sslClientKeystashFile,

  /// The keystore file created at the client containing the
  /// server certificate / CA root certificate. Not supported for IBM Db2 for i.
  final pulumi.Input<String?>? sslClientKeystoredbFile,

  /// The file which contains the self-signed server certificate
  /// / Certificate Authority (CA) certificate.
  final pulumi.Input<String?>? sslServerCertificateFile,

  /// The technology type of Db2Connection.
  final pulumi.Input<String?>? technologyType,

  /// The username Oracle Goldengate uses to connect to the DB2 database.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoldengateConnectionPropertiesDb2ConnectionPropertiesAdditionalAttribute
            >,
            List<Map<String, dynamic>>
          >(
            additionalAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateConnectionPropertiesDb2ConnectionPropertiesAdditionalAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'database': ?database,
      'host': ?host,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'port': ?port,
      'securityProtocol': ?securityProtocol,
      'sslClientKeystashFile': ?sslClientKeystashFile,
      'sslClientKeystoredbFile': ?sslClientKeystoredbFile,
      'sslServerCertificateFile': ?sslServerCertificateFile,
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
          GoldengateConnectionPropertiesDb2ConnectionPropertiesAdditionalAttribute
              .fromMap,
        ),
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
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
      sslClientKeystashFile: pulumi.decodeOptionalInput(
        map['sslClientKeystashFile'],
        pulumi.decodeString,
      ),
      sslClientKeystoredbFile: pulumi.decodeOptionalInput(
        map['sslClientKeystoredbFile'],
        pulumi.decodeString,
      ),
      sslServerCertificateFile: pulumi.decodeOptionalInput(
        map['sslServerCertificateFile'],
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
    );
  }
}
