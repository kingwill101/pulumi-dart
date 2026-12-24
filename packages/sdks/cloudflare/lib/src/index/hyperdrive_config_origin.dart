// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HyperdriveConfigOrigin({
  /// Defines the Client ID of the Access token to use when connecting to the origin database.
  final pulumi.Input<String?>? accessClientId,

  /// Defines the Client Secret of the Access Token to use when connecting to the origin database. The API never returns this write-only value.
  final pulumi.Input<String?>? accessClientSecret,

  /// Set the name of your origin database.
  required final pulumi.Input<String> database,

  /// Defines the publicly reachable hostname or IP of your origin database. Private, loopback, and link-local IP addresses are not allowed.
  final pulumi.Input<String?>? host,

  /// Set the password needed to access your origin database. The API never returns this write-only value.
  required final pulumi.Input<String> password,

  /// Defines the port of your origin database. Defaults to 5432 for PostgreSQL or 3306 for MySQL if not specified.
  final pulumi.Input<int?>? port,

  /// Specifies the URL scheme used to connect to your origin database.
  /// Available values: "postgres", "postgresql", "mysql".
  required final pulumi.Input<String> scheme,

  /// The identifier of the Workers VPC Service to connect through. Hyperdrive will egress through the specified VPC Service to reach the origin database.
  final pulumi.Input<String?>? serviceId,

  /// Set the user of your origin database.
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessClientId': ?accessClientId,
      'accessClientSecret': ?accessClientSecret,
      'database': database,
      'host': ?host,
      'password': password,
      'port': ?port,
      'scheme': scheme,
      'serviceId': ?serviceId,
      'user': user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessClientId: pulumi.decodeOptionalInput(
        map['accessClientId'],
        pulumi.decodeString,
      ),
      accessClientSecret: pulumi.decodeOptionalInput(
        map['accessClientSecret'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      scheme: pulumi.decodeInput(map['scheme'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
