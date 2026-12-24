// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_lvp_config_response.dart';
import 'bare_metal_lvp_share_config_response.dart';

/// BareMetalAdminStorageConfig specifies the cluster storage configuration.
class const BareMetalAdminStorageConfigResponse({
  /// Specifies the config for local PersistentVolumes backed by mounted node disks. These disks need to be formatted and mounted by the user, which can be done before or after cluster creation.
  required final pulumi.Input<BareMetalLvpConfigResponse> lvpNodeMountsConfig,

  /// Specifies the config for local PersistentVolumes backed by subdirectories in a shared filesystem. These subdirectores are automatically created during cluster creation.
  required final pulumi.Input<BareMetalLvpShareConfigResponse> lvpShareConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lvpNodeMountsConfig':
          pulumi.Input.mapInputValue<
            BareMetalLvpConfigResponse,
            Map<String, dynamic>
          >(lvpNodeMountsConfig, (value) => value.toMap()),
      'lvpShareConfig':
          pulumi.Input.mapInputValue<
            BareMetalLvpShareConfigResponse,
            Map<String, dynamic>
          >(lvpShareConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lvpNodeMountsConfig: pulumi.decodeObjectInput(
        map['lvpNodeMountsConfig'],
        BareMetalLvpConfigResponse.fromMap,
      ),
      lvpShareConfig: pulumi.decodeObjectInput(
        map['lvpShareConfig'],
        BareMetalLvpShareConfigResponse.fromMap,
      ),
    );
  }
}
