// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_secret_sync_config_rotation_config.dart';

class const GetClusterSecretSyncConfig({
  /// Enable the Sync as k8s secret add-on.
  required final pulumi.Input<bool> enabled,

  /// Configuration for Secret Sync auto rotation.
  required final pulumi.Input<List<GetClusterSecretSyncConfigRotationConfig>>
  rotationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rotationConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterSecretSyncConfigRotationConfig>,
            List<Map<String, dynamic>>
          >(
            rotationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterSecretSyncConfigRotationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rotationConfigs: pulumi.decodeInput(
        map['rotationConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterSecretSyncConfigRotationConfig.fromMap,
        ),
      ),
    );
  }
}
