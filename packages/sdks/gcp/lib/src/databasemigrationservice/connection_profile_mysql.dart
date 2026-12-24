// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_mysql_ssl.dart';

class const ConnectionProfileMysql({
  /// If the connection profile is a Cloud SQL database, use this field to provide the Cloud SQL instance ID.
  final pulumi.Input<String?>? cloudSqlId,

  /// The IP or hostname of the source MySQL database.
  final pulumi.Input<String?>? host,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database.
  /// This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// (Output)
  /// Output only. Indicates If this connection profile password is stored.
  final pulumi.Input<bool?>? passwordSet,

  /// The network port of the source MySQL database.
  final pulumi.Input<int?>? port,

  /// SSL configuration for the destination to connect to the source database.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileMysqlSsl?>? ssl,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudSqlId': ?cloudSqlId,
      'host': ?host,
      'password': ?password,
      'passwordSet': ?passwordSet,
      'port': ?port,
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileMysqlSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudSqlId: pulumi.decodeOptionalInput(
        map['cloudSqlId'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSet: pulumi.decodeOptionalInput(
        map['passwordSet'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        ConnectionProfileMysqlSsl.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
