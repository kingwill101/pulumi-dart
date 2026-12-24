// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'goldengate_connection_properties_microsoft_sqlserver_connection_properties_additional_attribute.dart';

class const GoldengateConnectionPropertiesMicrosoftSqlserverConnectionProperties({
  /// An array of name-value pair attribute entries.
  /// Used as additional parameters in connection string.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      GoldengateConnectionPropertiesMicrosoftSqlserverConnectionPropertiesAdditionalAttribute
    >?
  >?
  additionalAttributes,

  /// The name of the database.
  final pulumi.Input<String?>? database,

  /// The name or address of a host.
  final pulumi.Input<String?>? host,

  /// Input only. The password Oracle Goldengate uses for Microsoft SQL Server connection
  /// in plain text.
  final pulumi.Input<String?>? password,

  /// Input only. The resource name of a secret version in Secret Manager which contains
  /// the password Oracle Goldengate uses for Microsoft SQL Server
  /// connection.
  /// Format: projects/{project}/secrets/{secret}/versions/{version}.
  final pulumi.Input<String?>? passwordSecretVersion,

  /// The port of an endpoint usually specified for a connection.
  final pulumi.Input<int?>? port,

  /// Security Type for Microsoft SQL Server.
  /// Possible values:
  /// PLAIN
  /// TLS
  final pulumi.Input<String?>? securityProtocol,

  /// If set to true, the driver validates the certificate that is sent by the
  /// database server.
  final pulumi.Input<bool?>? serverCertificateValidationRequired,

  /// Database Certificate - The content of a .pem or .crt file
  /// containing the server public key (for 1-way SSL).
  final pulumi.Input<String?>? sslCaFile,

  /// The technology type of MicrosoftSqlserverConnection.
  final pulumi.Input<String?>? technologyType,

  /// The username Oracle Goldengate uses to connect to the Microsoft SQL
  /// Server.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoldengateConnectionPropertiesMicrosoftSqlserverConnectionPropertiesAdditionalAttribute
            >,
            List<Map<String, dynamic>>
          >(
            additionalAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  GoldengateConnectionPropertiesMicrosoftSqlserverConnectionPropertiesAdditionalAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'database': ?database,
      'host': ?host,
      'password': ?password,
      'passwordSecretVersion': ?passwordSecretVersion,
      'port': ?port,
      'securityProtocol': ?securityProtocol,
      'serverCertificateValidationRequired':
          ?serverCertificateValidationRequired,
      'sslCaFile': ?sslCaFile,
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
          GoldengateConnectionPropertiesMicrosoftSqlserverConnectionPropertiesAdditionalAttribute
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
      serverCertificateValidationRequired: pulumi.decodeOptionalInput(
        map['serverCertificateValidationRequired'],
        pulumi.decodeBool,
      ),
      sslCaFile: pulumi.decodeOptionalInput(
        map['sslCaFile'],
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
