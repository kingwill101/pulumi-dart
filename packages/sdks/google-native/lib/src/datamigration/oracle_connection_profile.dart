// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_ssh_tunnel_connectivity.dart';
import 'private_connectivity.dart';
import 'ssl_config.dart';

/// Specifies connection parameters required specifically for Oracle databases.
class const OracleConnectionProfile({
  /// Database service for the Oracle connection.
  required final pulumi.Input<String> databaseService,

  /// Forward SSH tunnel connectivity.
  final pulumi.Input<ForwardSshTunnelConnectivity?>? forwardSshConnectivity,

  /// The IP or hostname of the source Oracle database.
  required final pulumi.Input<String> host,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database. This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> password,

  /// The network port of the source Oracle database.
  required final pulumi.Input<int> port,

  /// Private connectivity.
  final pulumi.Input<PrivateConnectivity?>? privateConnectivity,

  /// SSL configuration for the connection to the source Oracle database. * Only `SERVER_ONLY` configuration is supported for Oracle SSL. * SSL is supported for Oracle versions 12 and above.
  final pulumi.Input<SslConfig?>? ssl,

  /// Static Service IP connectivity.
  final pulumi.Input<Map<String, dynamic>?>? staticServiceIpConnectivity,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseService': databaseService,
      'forwardSshConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ForwardSshTunnelConnectivity,
            Map<String, dynamic>
          >(forwardSshConnectivity, (value) => value.toMap()),
      'host': host,
      'password': password,
      'port': port,
      'privateConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateConnectivity,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<SslConfig, Map<String, dynamic>>(
            ssl,
            (value) => value.toMap(),
          ),
      'staticServiceIpConnectivity': ?staticServiceIpConnectivity,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseService: pulumi.decodeInput(
        map['databaseService'],
        pulumi.decodeString,
      ),
      forwardSshConnectivity: pulumi.decodeOptionalObjectInput(
        map['forwardSshConnectivity'],
        ForwardSshTunnelConnectivity.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateConnectivity'],
        PrivateConnectivity.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(map['ssl'], SslConfig.fromMap),
      staticServiceIpConnectivity: pulumi.decodeOptionalInput(
        map['staticServiceIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
