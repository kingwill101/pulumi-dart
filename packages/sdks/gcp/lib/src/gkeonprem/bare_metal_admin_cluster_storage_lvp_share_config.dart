// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_admin_cluster_storage_lvp_share_config_lvp_config.dart';

class const BareMetalAdminClusterStorageLvpShareConfig({
  /// Defines the machine path and storage class for the LVP Share.
  /// Structure is documented below.
  required final pulumi.Input<
    BareMetalAdminClusterStorageLvpShareConfigLvpConfig
  >
  lvpConfig,

  /// The number of subdirectories to create under path.
  final pulumi.Input<int?>? sharedPathPvCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lvpConfig':
          pulumi.Input.mapInputValue<
            BareMetalAdminClusterStorageLvpShareConfigLvpConfig,
            Map<String, dynamic>
          >(lvpConfig, (value) => value.toMap()),
      'sharedPathPvCount': ?sharedPathPvCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lvpConfig: pulumi.decodeObjectInput(
        map['lvpConfig'],
        BareMetalAdminClusterStorageLvpShareConfigLvpConfig.fromMap,
      ),
      sharedPathPvCount: pulumi.decodeOptionalInput(
        map['sharedPathPvCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
