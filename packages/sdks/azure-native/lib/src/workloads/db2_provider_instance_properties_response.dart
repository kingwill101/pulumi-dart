// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the DB2 provider properties.
class const Db2ProviderInstancePropertiesResponse({
  /// Gets or sets the db2 database name.
  final pulumi.Input<String?>? dbName,

  /// Gets or sets the db2 database password.
  final pulumi.Input<String?>? dbPassword,

  /// Gets or sets the key vault URI to secret with the database password.
  final pulumi.Input<String?>? dbPasswordUri,

  /// Gets or sets the db2 database sql port.
  final pulumi.Input<String?>? dbPort,

  /// Gets or sets the db2 database user name.
  final pulumi.Input<String?>? dbUsername,

  /// Gets or sets the target virtual machine name.
  final pulumi.Input<String?>? hostname,

  /// The provider type. For example, the value can be SapHana.
  /// Expected value is 'Db2'.
  required final pulumi.Input<String> providerType,

  /// Gets or sets the SAP System Identifier
  final pulumi.Input<String?>? sapSid,

  /// Gets or sets the blob URI to SSL certificate for the DB2 Database.
  final pulumi.Input<String?>? sslCertificateUri,

  /// Gets or sets certificate preference if secure communication is enabled.
  final pulumi.Input<String?>? sslPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': ?dbName,
      'dbPassword': ?dbPassword,
      'dbPasswordUri': ?dbPasswordUri,
      'dbPort': ?dbPort,
      'dbUsername': ?dbUsername,
      'hostname': ?hostname,
      'providerType': providerType,
      'sapSid': ?sapSid,
      'sslCertificateUri': ?sslCertificateUri,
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
      dbPort: pulumi.decodeOptionalInput(map['dbPort'], pulumi.decodeString),
      dbUsername: pulumi.decodeOptionalInput(
        map['dbUsername'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      providerType: pulumi.decodeInput(
        map['providerType'],
        pulumi.decodeString,
      ),
      sapSid: pulumi.decodeOptionalInput(map['sapSid'], pulumi.decodeString),
      sslCertificateUri: pulumi.decodeOptionalInput(
        map['sslCertificateUri'],
        pulumi.decodeString,
      ),
      sslPreference: pulumi.decodeOptionalInput(
        map['sslPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
