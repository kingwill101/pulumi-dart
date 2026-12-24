// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_ssl_config.dart';

/// Oracle database profile.
class const OracleProfile({
  /// Connection string attributes
  final pulumi.Input<Map<String, String>?>? connectionAttributes,

  /// Database for the Oracle connection.
  required final pulumi.Input<String> databaseService,

  /// Hostname for the Oracle connection.
  required final pulumi.Input<String> hostname,

  /// Optional. SSL configuration for the Oracle connection.
  final pulumi.Input<OracleSslConfig?>? oracleSslConfig,

  /// Password for the Oracle connection.
  required final pulumi.Input<String> password,

  /// Port for the Oracle connection, default value is 1521.
  final pulumi.Input<int?>? port,

  /// Username for the Oracle connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionAttributes': ?connectionAttributes,
      'databaseService': databaseService,
      'hostname': hostname,
      'oracleSslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OracleSslConfig,
            Map<String, dynamic>
          >(oracleSslConfig, (value) => value.toMap()),
      'password': password,
      'port': ?port,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionAttributes: pulumi.decodeOptionalInput(
        map['connectionAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databaseService: pulumi.decodeInput(
        map['databaseService'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      oracleSslConfig: pulumi.decodeOptionalObjectInput(
        map['oracleSslConfig'],
        OracleSslConfig.fromMap,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
