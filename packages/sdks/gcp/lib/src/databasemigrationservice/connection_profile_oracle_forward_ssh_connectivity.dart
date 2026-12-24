// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileOracleForwardSshConnectivity({
  /// Required. Hostname for the SSH tunnel.
  required final pulumi.Input<String> hostname,

  /// Input only. SSH password. Only one of `password` and `privateKey` can be configured.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? password,

  /// Port for the SSH tunnel, default value is 22.
  required final pulumi.Input<int> port,

  /// Input only. SSH private key. Only one of `password` and `privateKey` can be configured.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? privateKey,

  /// Required. Username for the SSH tunnel.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostname': hostname,
      'password': ?password,
      'port': port,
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
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      privateKey: pulumi.decodeOptionalInput(
        map['privateKey'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
