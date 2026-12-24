// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_ssl_config_response.dart';

/// Oracle database profile.
class const OracleProfileResponse({
  /// Connection string attributes
  required final pulumi.Input<Map<String, String>> connectionAttributes,

  /// Database for the Oracle connection.
  required final pulumi.Input<String> databaseService,

  /// Hostname for the Oracle connection.
  required final pulumi.Input<String> hostname,

  /// Optional. SSL configuration for the Oracle connection.
  required final pulumi.Input<OracleSslConfigResponse> oracleSslConfig,

  /// Password for the Oracle connection.
  required final pulumi.Input<String> password,

  /// Port for the Oracle connection, default value is 1521.
  required final pulumi.Input<int> port,

  /// Username for the Oracle connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionAttributes': connectionAttributes,
      'databaseService': databaseService,
      'hostname': hostname,
      'oracleSslConfig':
          pulumi.Input.mapInputValue<
            OracleSslConfigResponse,
            Map<String, dynamic>
          >(oracleSslConfig, (value) => value.toMap()),
      'password': password,
      'port': port,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionAttributes: pulumi.decodeInput(
        map['connectionAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      databaseService: pulumi.decodeInput(
        map['databaseService'],
        pulumi.decodeString,
      ),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      oracleSslConfig: pulumi.decodeObjectInput(
        map['oracleSslConfig'],
        OracleSslConfigResponse.fromMap,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
