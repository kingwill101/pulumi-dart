// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ContainerPort represents a network port in a single container.
class const GoogleCloudRunV2ContainerPort({
  /// Port number the container listens on. This must be a valid TCP port number, 0 &lt; container_port &lt; 65536.
  final pulumi.Input<int?>? containerPort,

  /// If specified, used to specify which protocol to use. Allowed values are "http1" and "h2c".
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerPort': ?containerPort, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
