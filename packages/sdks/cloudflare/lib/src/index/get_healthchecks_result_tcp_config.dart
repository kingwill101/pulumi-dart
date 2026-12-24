// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetHealthchecksResultTcpConfig({
  /// The TCP connection method to use for the health check.
  /// Available values: "connectionEstablished".
  required final pulumi.Input<String> method,

  /// Port number to connect to for the health check. Defaults to 80.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'method': method, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
