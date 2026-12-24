// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_postgresql_profile_ssl_config.dart';

class const ConnectionProfilePostgresqlProfile({
  /// Database for the PostgreSQL connection.
  required final pulumi.Input<String> database,

  /// Hostname for the PostgreSQL connection.
  required final pulumi.Input<String> hostname,

  /// Password for the PostgreSQL connection.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// Port for the PostgreSQL connection.
  final pulumi.Input<int?>? port,

  /// A reference to a Secret Manager resource name storing the user's password.
  final pulumi.Input<String?>? secretManagerStoredPassword,

  /// SSL configuration for the PostgreSQL connection.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfilePostgresqlProfileSslConfig?>? sslConfig,

  /// Username for the PostgreSQL connection.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'hostname': hostname,
      'password': ?password,
      'port': ?port,
      'secretManagerStoredPassword': ?secretManagerStoredPassword,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfilePostgresqlProfileSslConfig,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      secretManagerStoredPassword: pulumi.decodeOptionalInput(
        map['secretManagerStoredPassword'],
        pulumi.decodeString,
      ),
      sslConfig: pulumi.decodeOptionalObjectInput(
        map['sslConfig'],
        ConnectionProfilePostgresqlProfileSslConfig.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
