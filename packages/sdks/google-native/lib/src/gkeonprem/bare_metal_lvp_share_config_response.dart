// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_lvp_config_response.dart';

/// Specifies the configs for local persistent volumes under a shared file system.
class const BareMetalLvpShareConfigResponse({
  /// Defines the machine path and storage class for the LVP Share.
  required final pulumi.Input<BareMetalLvpConfigResponse> lvpConfig,

  /// The number of subdirectories to create under path.
  required final pulumi.Input<int> sharedPathPvCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lvpConfig':
          pulumi.Input.mapInputValue<
            BareMetalLvpConfigResponse,
            Map<String, dynamic>
          >(lvpConfig, (value) => value.toMap()),
      'sharedPathPvCount': sharedPathPvCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lvpConfig: pulumi.decodeObjectInput(
        map['lvpConfig'],
        BareMetalLvpConfigResponse.fromMap,
      ),
      sharedPathPvCount: pulumi.decodeInput(
        map['sharedPathPvCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
