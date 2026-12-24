// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a network port in a container.
class const GoogleCloudAiplatformV1beta1PortResponse({
  /// The number of the port to expose on the pod's IP address. Must be a valid port number, between 1 and 65535 inclusive.
  required final pulumi.Input<int> containerPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerPort': containerPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeInput(map['containerPort'], pulumi.decodeInt),
    );
  }
}
