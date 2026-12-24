// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A readiness check to be performed on a workstation.
class const ReadinessCheckResponseWorkstationsV1beta({
  /// Optional. Path to which the request should be sent.
  required final pulumi.Input<String> path,

  /// Optional. Port to which the request should be sent.
  required final pulumi.Input<int> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
    );
  }
}
