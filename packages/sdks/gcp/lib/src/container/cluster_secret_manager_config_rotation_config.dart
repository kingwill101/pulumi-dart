// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterSecretManagerConfigRotationConfig({
  /// Enable the roation in Sync as K8s secret feature for this cluster.
  required final pulumi.Input<bool> enabled,

  /// The interval between two consecutive rotations. Default rotation interval is 2 minutes.
  final pulumi.Input<String?>? rotationInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rotationInterval': ?rotationInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rotationInterval: pulumi.decodeOptionalInput(
        map['rotationInterval'],
        pulumi.decodeString,
      ),
    );
  }
}
