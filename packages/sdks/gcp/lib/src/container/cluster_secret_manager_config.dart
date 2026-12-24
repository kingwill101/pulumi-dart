// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_secret_manager_config_rotation_config.dart';

class const ClusterSecretManagerConfig({
  /// Enable the Secret Manager add-on for this cluster.
  required final pulumi.Input<bool> enabled,

  /// config for secret manager auto rotation. Structure is documented below
  final pulumi.Input<ClusterSecretManagerConfigRotationConfig?>? rotationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rotationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSecretManagerConfigRotationConfig,
            Map<String, dynamic>
          >(rotationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rotationConfig: pulumi.decodeOptionalObjectInput(
        map['rotationConfig'],
        ClusterSecretManagerConfigRotationConfig.fromMap,
      ),
    );
  }
}
