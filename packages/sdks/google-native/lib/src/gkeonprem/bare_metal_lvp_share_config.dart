// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_lvp_config.dart';

/// Specifies the configs for local persistent volumes under a shared file system.
class const BareMetalLvpShareConfig({
  /// Defines the machine path and storage class for the LVP Share.
  required final pulumi.Input<BareMetalLvpConfig> lvpConfig,

  /// The number of subdirectories to create under path.
  final pulumi.Input<int?>? sharedPathPvCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lvpConfig':
          pulumi.Input.mapInputValue<BareMetalLvpConfig, Map<String, dynamic>>(
            lvpConfig,
            (value) => value.toMap(),
          ),
      'sharedPathPvCount': ?sharedPathPvCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lvpConfig: pulumi.decodeObjectInput(
        map['lvpConfig'],
        BareMetalLvpConfig.fromMap,
      ),
      sharedPathPvCount: pulumi.decodeOptionalInput(
        map['sharedPathPvCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
