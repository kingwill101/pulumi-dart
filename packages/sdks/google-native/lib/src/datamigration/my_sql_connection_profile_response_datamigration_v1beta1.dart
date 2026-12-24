// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_config_response_datamigration_v1beta1.dart';

/// Specifies connection parameters required specifically for MySQL databases.
class const MySqlConnectionProfileResponseDatamigrationV1beta1({
  /// If the source is a Cloud SQL database, use this field to provide the Cloud SQL instance ID of the source.
  required final pulumi.Input<String> cloudSqlId,

  /// The IP or hostname of the source MySQL database.
  required final pulumi.Input<String> host,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database. This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> password,

  /// Indicates If this connection profile password is stored.
  required final pulumi.Input<bool> passwordSet,

  /// The network port of the source MySQL database.
  required final pulumi.Input<int> port,

  /// SSL configuration for the destination to connect to the source database.
  required final pulumi.Input<SslConfigResponseDatamigrationV1beta1> ssl,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlId': cloudSqlId,
      'host': host,
      'password': password,
      'passwordSet': passwordSet,
      'port': port,
      'ssl':
          pulumi.Input.mapInputValue<
            SslConfigResponseDatamigrationV1beta1,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlId: pulumi.decodeInput(map['cloudSqlId'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordSet: pulumi.decodeInput(map['passwordSet'], pulumi.decodeBool),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      ssl: pulumi.decodeObjectInput(
        map['ssl'],
        SslConfigResponseDatamigrationV1beta1.fromMap,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
