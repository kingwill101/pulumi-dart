// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_profile_oracle_forward_ssh_connectivity.dart';
import 'connection_profile_oracle_private_connectivity.dart';
import 'connection_profile_oracle_ssl.dart';

class const ConnectionProfileOracle({
  /// Required. Database service for the Oracle connection.
  required final pulumi.Input<String> databaseService,

  /// SSL configuration for the destination to connect to the source database.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileOracleForwardSshConnectivity?>?
  forwardSshConnectivity,

  /// Required. The IP or hostname of the source Oracle database.
  required final pulumi.Input<String> host,

  /// Required. Input only. The password for the user that Database Migration Service will be using to connect to the database.
  /// This field is not returned on request, and the value is encrypted when stored in Database Migration Service.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> password,

  /// (Output)
  /// Output only. Indicates If this connection profile password is stored.
  final pulumi.Input<bool?>? passwordSet,

  /// Required. The network port of the source Oracle database.
  required final pulumi.Input<int> port,

  /// Configuration for using a private network to communicate with the source database
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileOraclePrivateConnectivity?>?
  privateConnectivity,

  /// SSL configuration for the destination to connect to the source database.
  /// Structure is documented below.
  final pulumi.Input<ConnectionProfileOracleSsl?>? ssl,

  /// This object has no nested fields.
  /// Static IP address connectivity configured on service project.
  final pulumi.Input<Map<String, dynamic>?>? staticServiceIpConnectivity,

  /// Required. The username that Database Migration Service will use to connect to the database. The value is encrypted when stored in Database Migration Service.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseService': databaseService,
      'forwardSshConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileOracleForwardSshConnectivity,
            Map<String, dynamic>
          >(forwardSshConnectivity, (value) => value.toMap()),
      'host': host,
      'password': password,
      'passwordSet': ?passwordSet,
      'port': port,
      'privateConnectivity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileOraclePrivateConnectivity,
            Map<String, dynamic>
          >(privateConnectivity, (value) => value.toMap()),
      'ssl':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionProfileOracleSsl,
            Map<String, dynamic>
          >(ssl, (value) => value.toMap()),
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
        ConnectionProfileOracleForwardSshConnectivity.fromMap,
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      password: pulumi.decodeInput(map['password'], pulumi.decodeString),
      passwordSet: pulumi.decodeOptionalInput(
        map['passwordSet'],
        pulumi.decodeBool,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateConnectivity: pulumi.decodeOptionalObjectInput(
        map['privateConnectivity'],
        ConnectionProfileOraclePrivateConnectivity.fromMap,
      ),
      ssl: pulumi.decodeOptionalObjectInput(
        map['ssl'],
        ConnectionProfileOracleSsl.fromMap,
      ),
      staticServiceIpConnectivity: pulumi.decodeOptionalInput(
        map['staticServiceIpConnectivity'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
