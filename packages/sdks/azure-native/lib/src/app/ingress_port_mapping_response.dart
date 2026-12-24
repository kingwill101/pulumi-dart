// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Port mappings of container app ingress
class const IngressPortMappingResponse({
  /// Specifies the exposed port for the target port. If not specified, it defaults to target port
  final pulumi.Input<int?>? exposedPort,

  /// Specifies whether the app port is accessible outside of the environment
  required final pulumi.Input<bool> external,

  /// Specifies the port user's container listens on
  required final pulumi.Input<int> targetPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exposedPort': ?exposedPort,
      'external': external,
      'targetPort': targetPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exposedPort: pulumi.decodeOptionalInput(
        map['exposedPort'],
        pulumi.decodeInt,
      ),
      external: pulumi.decodeInput(map['external'], pulumi.decodeBool),
      targetPort: pulumi.decodeInput(map['targetPort'], pulumi.decodeInt),
    );
  }
}
