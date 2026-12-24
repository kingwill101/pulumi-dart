// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_service_connect_connectivity_response.dart';
import 'ssl_config_response.dart';

/// Specifies connection parameters required specifically for PostgreSQL databases.
class const PostgreSqlConnectionProfileResponse({
  /// Optional. If the destination is an AlloyDB database, use this field to provide the AlloyDB cluster ID.
  required final pulumi.Input<String> alloydbClusterId,

  /// If the source is a Cloud SQL database, use this field to provide the Cloud SQL instance ID of the source.
  required final pulumi.Input<String> cloudSqlId,

  /// The IP or hostname of the source PostgreSQL database.
  required final pulumi.Input<String> host,

  /// If the source is a Cloud SQL database, this field indicates the network architecture it's associated with.
  required final pulumi.Input<String> networkArchitecture,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database. This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> password,

  /// Indicates If this connection profile password is stored.
  required final pulumi.Input<bool> passwordSet,

  /// The network port of the source PostgreSQL database.
  required final pulumi.Input<int> port,

  /// Private service connect connectivity.
  required final pulumi.Input<PrivateServiceConnectConnectivityResponse>
  privateServiceConnectConnectivity,

  /// SSL configuration for the destination to connect to the source database.
  required final pulumi.Input<SslConfigResponse> ssl,

  /// Static ip connectivity data (default, no additional details needed).
  required final pulumi.Input<Map<String, dynamic>> staticIpConnectivity,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alloydbClusterId': alloydbClusterId,
      'cloudSqlId': cloudSqlId,
      'host': host,
      'networkArchitecture': networkArchitecture,
      'password': password,
      'passwordSet': passwordSet,
      'port': port,
      'privateServiceConnectConnectivity':
          pulumi.Input.mapInputValue<
            PrivateServiceConnectConnectivityResponse,
            Map<String, dynamic>
          >(privateServiceConnectConnectivity, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<SslConfigResponse, Map<String, dynamic>>(
            ssl,
            (value) => value.toMap(),
          ),
      'staticIpConnectivity': staticIpConnectivity,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alloydbClusterId: pulumi.decodeInput(
        map['alloydbClusterId'],
        pulumi.decodeString,
      ),
      cloudSqlId: pulumi.decodeInput(map['cloudSqlId'], pulumi.decodeString),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      networkArchitecture: pulumi.decodeInput(
        map['networkArchitecture'],
        pulumi.decodeString,
      ),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordSet: pulumi.decodeInput(map['passwordSet'], pulumi.decodeBool),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateServiceConnectConnectivity: pulumi.decodeObjectInput(
        map['privateServiceConnectConnectivity'],
        PrivateServiceConnectConnectivityResponse.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(map['ssl'], SslConfigResponse.fromMap),
      staticIpConnectivity: pulumi.decodeInput(
        map['staticIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
