// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_postgresql_private_connectivity.dart';
import 'connection_profile_postgresql_ssl.dart';

class const ConnectionProfilePostgresql({
  /// If the connection profile is an AlloyDB instance, use this field to provide the AlloyDB cluster ID.
  final pulumi.Input<String?>? alloydbClusterId,

  /// If the connection profile is a Cloud SQL database, use this field to provide the Cloud SQL instance ID.
  final pulumi.Input<String?>? cloudSqlId,

  /// The name of the specific database within the host.
  final pulumi.Input<String?>? database,

  /// The IP or hostname of the source MySQL database.
  final pulumi.Input<String?>? host,

  /// (Output)
  /// Output only. If the source is a Cloud SQL database, this field indicates the network architecture it's associated with.
  final pulumi.Input<String?>? networkArchitecture,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database.
  /// This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// (Output)
  /// Output only. Indicates If this connection profile password is stored.
  final pulumi.Input<bool?>? passwordSet,

  /// The network port of the source MySQL database.
  final pulumi.Input<int?>? port,

  /// Private connectivity.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfilePostgresqlPrivateConnectivity?>?
  privateConnectivity,

  /// SSL configuration for the destination to connect to the source database.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfilePostgresqlSsl?>? ssl,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloydbClusterId': ?alloydbClusterId,
      'cloudSqlId': ?cloudSqlId,
      'database': ?database,
      'host': ?host,
      'networkArchitecture': ?networkArchitecture,
      'password': ?password,
      'passwordSet': ?passwordSet,
      'port': ?port,
      'privateConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfilePostgresqlPrivateConnectivity,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfilePostgresqlSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloydbClusterId: pulumi.decodeOptionalInput(
        map['alloydbClusterId'],
        pulumi.decodeString,
      ),
      cloudSqlId: pulumi.decodeOptionalInput(
        map['cloudSqlId'],
        pulumi.decodeString,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      networkArchitecture: pulumi.decodeOptionalInput(
        map['networkArchitecture'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      passwordSet: pulumi.decodeOptionalInput(
        map['passwordSet'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      privateConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateConnectivity'],
        ConnectionProfilePostgresqlPrivateConnectivity.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        ConnectionProfilePostgresqlSsl.fromMap,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
