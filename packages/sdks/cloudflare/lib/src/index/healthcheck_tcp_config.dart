// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HealthcheckTcpConfig({
  /// The TCP connection method to use for the health check.
  /// Available values: "connectionEstablished".
  final pulumi.Input<String?>? method,

  /// Port number to connect to for the health check. Defaults to 80.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': ?method, 'port': ?port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
