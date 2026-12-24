// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a network port in a single container. This message is a subset of the [Kubernetes ContainerPort v1 core specification](https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.18/#containerport-v1-core).
class const GoogleCloudMlV1ContainerPort({
  /// Number of the port to expose on the container. This must be a valid port number: 0 &lt; PORT_NUMBER &lt; 65536.
  final pulumi.Input<int?>? containerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerPort': ?containerPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
