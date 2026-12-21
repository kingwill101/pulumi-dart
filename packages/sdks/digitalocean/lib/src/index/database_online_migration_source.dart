// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DatabaseOnlineMigrationSource {
  /// The name of the default database
  final pulumi.Input<String> dbName;
  /// The FQDN pointing to the database cluster's current primary node.
  final pulumi.Input<String> host;
  /// The password for the source database user. This value is stored in the Terraform state. Exactly one of `password` or `passwordWo` must be set.
  final pulumi.Input<String?>? password;
  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password for the source database user as a write-only argument. It is never stored in the Terraform state. It is still recorded in plan files as part of the configuration snapshot, so treat plan files as sensitive. Requires Terraform 1.11 or later and must be used with `passwordWoVersion`.
  final pulumi.Input<String?>? passwordWo;
  /// An integer version of `passwordWo`. Terraform cannot detect changes to write-only values, so change this value to update the password.
  final pulumi.Input<int?>? passwordWoVersion;
  /// The port on which the database cluster is listening.
  final pulumi.Input<int> port;
  /// The default user for the database.
  final pulumi.Input<String> username;

  /// Creates a new [DatabaseOnlineMigrationSource].
  /// [dbName] The name of the default database
  /// [host] The FQDN pointing to the database cluster's current primary node.
  /// [password] The password for the source database user. This value is stored in the Terraform state. Exactly one of `password` or `passwordWo` must be set.
  /// [passwordWo] **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// [passwordWoVersion] An integer version of `passwordWo`. Terraform cannot detect changes to write-only values, so change this value to update the password.
  /// [port] The port on which the database cluster is listening.
  /// [username] The default user for the database.
  const DatabaseOnlineMigrationSource({
    required this.dbName,
    required this.host,
    this.password,
    this.passwordWo,
    this.passwordWoVersion,
    required this.port,
    required this.username,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dbName': dbName,
      'host': host,
      'password': ?password,
      'passwordWo': ?passwordWo,
      'passwordWoVersion': ?passwordWoVersion,
      'port': port,
      'username': username,
    };
  }

  factory DatabaseOnlineMigrationSource.fromMap(Map<String, dynamic> map) {
    return DatabaseOnlineMigrationSource(
      dbName: pulumi.Input.fromValue(map['dbName'] as String),
      host: pulumi.Input.fromValue(map['host'] as String),
      password: (() { final guardedValue = map['password']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      passwordWo: (() { final guardedValue = map['passwordWo']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      passwordWoVersion: (() { final guardedValue = map['passwordWoVersion']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      port: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['port'])),
      username: pulumi.Input.fromValue(map['username'] as String),
    );
  }
}
