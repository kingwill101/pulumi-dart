// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the provider properties.
class const HanaDbProviderInstancePropertiesResponse({
  /// Gets or sets the hana database name.
  final pulumi.Input<String?>? dbName,

  /// Gets or sets the database password.
  final pulumi.Input<String?>? dbPassword,

  /// Gets or sets the key vault URI to secret with the database password.
  final pulumi.Input<String?>? dbPasswordUri,

  /// Gets or sets the database user name.
  final pulumi.Input<String?>? dbUsername,

  /// Gets or sets the target virtual machine size.
  final pulumi.Input<String?>? hostname,

  /// Gets or sets the database instance number.
  final pulumi.Input<String?>? instanceNumber,

  /// The provider type. For example, the value can be SapHana.
  /// Expected value is 'SapHana'.
  required final pulumi.Input<String> providerType,

  /// Gets or sets the SAP System Identifier.
  final pulumi.Input<String?>? sapSid,

  /// Gets or sets the database sql port.
  final pulumi.Input<String?>? sqlPort,

  /// Gets or sets the blob URI to SSL certificate for the DB.
  final pulumi.Input<String?>? sslCertificateUri,

  /// Gets or sets the hostname(s) in the SSL certificate.
  final pulumi.Input<String?>? sslHostNameInCertificate,

  /// Gets or sets certificate preference if secure communication is enabled.
  final pulumi.Input<String?>? sslPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': ?dbName,
      'dbPassword': ?dbPassword,
      'dbPasswordUri': ?dbPasswordUri,
      'dbUsername': ?dbUsername,
      'hostname': ?hostname,
      'instanceNumber': ?instanceNumber,
      'providerType': providerType,
      'sapSid': ?sapSid,
      'sqlPort': ?sqlPort,
      'sslCertificateUri': ?sslCertificateUri,
      'sslHostNameInCertificate': ?sslHostNameInCertificate,
      'sslPreference': ?sslPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      dbPassword: pulumi.decodeOptionalInput(
        map['dbPassword'],
        pulumi.decodeString,
      ),
      dbPasswordUri: pulumi.decodeOptionalInput(
        map['dbPasswordUri'],
        pulumi.decodeString,
      ),
      dbUsername: pulumi.decodeOptionalInput(
        map['dbUsername'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      instanceNumber: pulumi.decodeOptionalInput(
        map['instanceNumber'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      sapSid: pulumi.decodeOptionalInput(map['sapSid'], pulumi.decodeString),
      sqlPort: pulumi.decodeOptionalInput(map['sqlPort'], pulumi.decodeString),
      sslCertificateUri: pulumi.decodeOptionalInput(
        map['sslCertificateUri'],
        pulumi.decodeString,
      ),
      sslHostNameInCertificate: pulumi.decodeOptionalInput(
        map['sslHostNameInCertificate'],
        pulumi.decodeString,
      ),
      sslPreference: pulumi.decodeOptionalInput(
        map['sslPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
