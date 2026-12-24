// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_service_connect_connectivity.dart';
import 'ssl_config.dart';

/// Specifies connection parameters required specifically for PostgreSQL databases.
class const PostgreSqlConnectionProfile({
  /// Optional. If the destination is an AlloyDB database, use this field to provide the AlloyDB cluster ID.
  final pulumi.Input<String?>? alloydbClusterId,

  /// If the source is a Cloud SQL database, use this field to provide the Cloud SQL instance ID of the source.
  final pulumi.Input<String?>? cloudSqlId,

  /// The IP or hostname of the source PostgreSQL database.
  required final pulumi.Input<String> host,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database. This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> password,

  /// The network port of the source PostgreSQL database.
  required final pulumi.Input<int> port,

  /// Private service connect connectivity.
  final pulumi.Input<PrivateServiceConnectConnectivity?>?
  privateServiceConnectConnectivity,

  /// SSL configuration for the destination to connect to the source database.
  final pulumi.Input<SslConfig?>? ssl,

  /// Static ip connectivity data (default, no additional details needed).
  final pulumi.Input<Map<String, dynamic>?>? staticIpConnectivity,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloydbClusterId': ?alloydbClusterId,
      'cloudSqlId': ?cloudSqlId,
      'host': host,
      'password': password,
      'port': port,
      'privateServiceConnectConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateServiceConnectConnectivity,
            Map<String, dynamic>
          >(privateServiceConnectConnectivity, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<SslConfig, Map<String, dynamic>>(
            ssl,
            (value) => value.toMap(),
          ),
      'staticIpConnectivity': ?staticIpConnectivity,
      'username': username,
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
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateServiceConnectConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateServiceConnectConnectivity'],
        PrivateServiceConnectConnectivity.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(map['ssl'], SslConfig.fromMap),
      staticIpConnectivity: pulumi.decodeOptionalInput(
        map['staticIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
