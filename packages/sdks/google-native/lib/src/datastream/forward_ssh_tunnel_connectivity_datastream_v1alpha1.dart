// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Forward SSH Tunnel connectivity.
class const ForwardSshTunnelConnectivityDatastreamV1alpha1({
  /// Hostname for the SSH tunnel.
  required final pulumi.Input<String> hostname,

  /// Input only. SSH password.
  final pulumi.Input<String?>? password,

  /// Port for the SSH tunnel, default value is 22.
  final pulumi.Input<int?>? port,

  /// Input only. SSH private key.
  final pulumi.Input<String?>? privateKey,

  /// Username for the SSH tunnel.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'password': ?password,
      'port': ?port,
      'privateKey': ?privateKey,
      'username': username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
