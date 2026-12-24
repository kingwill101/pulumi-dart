// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_ssl_config_datastream_v1alpha1.dart';

/// MySQL database profile.
class const MysqlProfileDatastreamV1alpha1({
  /// Hostname for the MySQL connection.
  required final pulumi.Input<String> hostname,

  /// Input only. Password for the MySQL connection.
  required final pulumi.Input<String> password,

  /// Port for the MySQL connection, default value is 3306.
  final pulumi.Input<int?>? port,

  /// SSL configuration for the MySQL connection.
  final pulumi.Input<MysqlSslConfigDatastreamV1alpha1?>? sslConfig,

  /// Username for the MySQL connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'password': password,
      'port': ?port,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MysqlSslConfigDatastreamV1alpha1,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      sslConfig: pulumi.decodeOptionalObjectInput(
        map['sslConfig'],
        MysqlSslConfigDatastreamV1alpha1.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
