// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'forward_ssh_tunnel_connectivity_response.dart';
import 'private_connectivity_response.dart';
import 'ssl_config_response.dart';

/// Specifies connection parameters required specifically for Oracle databases.
class const OracleConnectionProfileResponse({
  /// Database service for the Oracle connection.
  required final pulumi.Input<String> databaseService,

  /// Forward SSH tunnel connectivity.
  required final pulumi.Input<ForwardSshTunnelConnectivityResponse>
  forwardSshConnectivity,

  /// The IP or hostname of the source Oracle database.
  required final pulumi.Input<String> host,

  /// Input only. The password for the user that Database Migration Service will be using to connect to the database. This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> password,

  /// Indicates whether a new password is included in the request.
  required final pulumi.Input<bool> passwordSet,

  /// The network port of the source Oracle database.
  required final pulumi.Input<int> port,

  /// Private connectivity.
  required final pulumi.Input<PrivateConnectivityResponse> privateConnectivity,

  /// SSL configuration for the connection to the source Oracle database. * Only `SERVER_ONLY` configuration is supported for Oracle SSL. * SSL is supported for Oracle versions 12 and above.
  required final pulumi.Input<SslConfigResponse> ssl,

  /// Static Service IP connectivity.
  required final pulumi.Input<Map<String, dynamic>> staticServiceIpConnectivity,

  /// The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseService': databaseService,
      'forwardSshConnectivity':
          pulumi.Input.mapInputValue<
            ForwardSshTunnelConnectivityResponse,
            Map<String, dynamic>
          >(forwardSshConnectivity, (value) => value.toMap()),
      'host': host,
      'password': password,
      'passwordSet': passwordSet,
      'port': port,
      'privateConnectivity':
          pulumi.Input.mapInputValue<
            PrivateConnectivityResponse,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'ssl':
          pulumi.Input.mapInputValue<SslConfigResponse, Map<String, dynamic>>(
            ssl,
            (value) => value.toMap(),
          ),
      'staticServiceIpConnectivity': staticServiceIpConnectivity,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseService: pulumi.decodeInput(
        map['databaseService'],
        pulumi.decodeString,
      ),
      forwardSshConnectivity: pulumi.decodeObjectInput(
        map['forwardSshConnectivity'],
        ForwardSshTunnelConnectivityResponse.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordSet: pulumi.decodeInput(map['passwordSet'], pulumi.decodeBool),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateConnectivity: pulumi.decodeObjectInput(
        map['privateConnectivity'],
        PrivateConnectivityResponse.fromMap,
      ),
      ssl: pulumi.decodeObjectInput(map['ssl'], SslConfigResponse.fromMap),
      staticServiceIpConnectivity: pulumi.decodeInput(
        map['staticServiceIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
