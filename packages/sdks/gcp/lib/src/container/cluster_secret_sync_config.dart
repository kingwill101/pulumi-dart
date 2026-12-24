// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_secret_sync_config_rotation_config.dart';

class const ClusterSecretSyncConfig({
  /// Enable the Sync as K8s secret feature for this cluster.
  required final pulumi.Input<bool> enabled,

  /// config for secret sync auto rotation. Structure is docuemented below
  final pulumi.Input<ClusterSecretSyncConfigRotationConfig?>? rotationConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rotationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterSecretSyncConfigRotationConfig,
            Map<String, dynamic>
          >(rotationConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rotationConfig: pulumi.decodeOptionalObjectInput(
        map['rotationConfig'],
        ClusterSecretSyncConfigRotationConfig.fromMap,
      ),
    );
  }
}
