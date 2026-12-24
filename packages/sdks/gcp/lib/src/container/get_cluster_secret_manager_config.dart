// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_secret_manager_config_rotation_config.dart';

class const GetClusterSecretManagerConfig({
  /// Enable the Secret manager csi component.
  required final pulumi.Input<bool> enabled,

  /// Configuration for Secret Manager auto rotation.
  required final pulumi.Input<List<GetClusterSecretManagerConfigRotationConfig>>
  rotationConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'rotationConfigs':
          pulumi.Input.mapInputValue<
            List<GetClusterSecretManagerConfigRotationConfig>,
            List<Map<String, dynamic>>
          >(
            rotationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterSecretManagerConfigRotationConfig,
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
          GetClusterSecretManagerConfigRotationConfig.fromMap,
        ),
      ),
    );
  }
}
