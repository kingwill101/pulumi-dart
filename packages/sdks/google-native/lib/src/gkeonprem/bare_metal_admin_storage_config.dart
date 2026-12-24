// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_lvp_config.dart';
import 'bare_metal_lvp_share_config.dart';

/// BareMetalAdminStorageConfig specifies the cluster storage configuration.
class const BareMetalAdminStorageConfig({
  /// Specifies the config for local PersistentVolumes backed by mounted node disks. These disks need to be formatted and mounted by the user, which can be done before or after cluster creation.
  required final pulumi.Input<BareMetalLvpConfig> lvpNodeMountsConfig,

  /// Specifies the config for local PersistentVolumes backed by subdirectories in a shared filesystem. These subdirectores are automatically created during cluster creation.
  required final pulumi.Input<BareMetalLvpShareConfig> lvpShareConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lvpNodeMountsConfig':
          pulumi.Input.mapInputValue<BareMetalLvpConfig, Map<String, dynamic>>(
            lvpNodeMountsConfig,
            (value) => value.toMap(),
          ),
      'lvpShareConfig':
          pulumi.Input.mapInputValue<
            BareMetalLvpShareConfig,
            Map<String, dynamic>
          >(lvpShareConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lvpNodeMountsConfig: pulumi.decodeObjectInput(
        map['lvpNodeMountsConfig'],
        BareMetalLvpConfig.fromMap,
      ),
      lvpShareConfig: pulumi.decodeObjectInput(
        map['lvpShareConfig'],
        BareMetalLvpShareConfig.fromMap,
      ),
    );
  }
}
