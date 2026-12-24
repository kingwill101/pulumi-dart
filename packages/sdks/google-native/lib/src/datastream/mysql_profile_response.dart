// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_ssl_config_response.dart';

/// MySQL database profile.
class const MysqlProfileResponse({
  /// Hostname for the MySQL connection.
  required final pulumi.Input<String> hostname,

  /// Input only. Password for the MySQL connection.
  required final pulumi.Input<String> password,

  /// Port for the MySQL connection, default value is 3306.
  required final pulumi.Input<int> port,

  /// SSL configuration for the MySQL connection.
  required final pulumi.Input<MysqlSslConfigResponse> sslConfig,

  /// Username for the MySQL connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'password': password,
      'port': port,
      'sslConfig':
          pulumi.Input.mapInputValue<
            MysqlSslConfigResponse,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      sslConfig: pulumi.decodeObjectInput(
        map['sslConfig'],
        MysqlSslConfigResponse.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
