// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseOnlineMigrationSource({
  /// The name of the default database
  required final pulumi.Input<String> dbName,

  /// The FQDN pointing to the database cluster's current primary node.
  required final pulumi.Input<String> host,

  /// The password for the source database user. This value is stored in the Terraform state. Exactly one of `password` or `passwordWo` must be set.
  final pulumi.Input<String?>? password,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password for the source database user as a write-only argument. It is never stored in the Terraform state. It is still recorded in plan files as part of the configuration snapshot, so treat plan files as sensitive. Requires Terraform 1.11 or later and must be used with `passwordWoVersion`.
  final pulumi.Input<String?>? passwordWo,

  /// An integer version of `passwordWo`. Terraform cannot detect changes to write-only values, so change this value to update the password.
  final pulumi.Input<int?>? passwordWoVersion,

  /// The port on which the database cluster is listening.
  required final pulumi.Input<int> port,

  /// The default user for the database.
  required final pulumi.Input<String> username,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dbName: pulumi.decodeInput(map['dbName'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordWo: pulumi.decodeOptionalInput(
        map['passwordWo'],
        pulumi.decodeString,
      ),
      passwordWoVersion: pulumi.decodeOptionalInput(
        map['passwordWoVersion'],
        pulumi.decodeInt,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
