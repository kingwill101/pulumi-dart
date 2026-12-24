// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Kubernetes node IP configuration
class const KubernetesIPConfigurationResponse({
  /// IP address of the Kubernetes node.
  final pulumi.Input<String?>? ipAddress,

  /// Port of the Kubernetes node.
  required final pulumi.Input<String> port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddress': ?ipAddress, 'port': port};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeInput(map['port'], pulumi.decodeString),
    );
  }
}
