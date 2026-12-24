// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_config_gkehub_v1alpha.dart';
import 'security_posture_config_gkehub_v1alpha.dart';

/// DefaultClusterConfig describes the default cluster configurations to be applied to all clusters born-in-fleet.
class const DefaultClusterConfigGkehubV1alpha({
  /// Optional. Enable/Disable binary authorization features for the cluster.
  final pulumi.Input<BinaryAuthorizationConfigGkehubV1alpha?>?
  binaryAuthorizationConfig,

  /// Enable/Disable Security Posture features for the cluster.
  final pulumi.Input<SecurityPostureConfigGkehubV1alpha?>?
  securityPostureConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryAuthorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationConfigGkehubV1alpha,
            Map<String, dynamic>
          >(binaryAuthorizationConfig, (value) => value.toMap()),
      'securityPostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigGkehubV1alpha,
            Map<String, dynamic>
          >(securityPostureConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryAuthorizationConfig: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorizationConfig'],
        BinaryAuthorizationConfigGkehubV1alpha.fromMap,
      ),
      securityPostureConfig: pulumi.decodeOptionalObjectInput(
        map['securityPostureConfig'],
        SecurityPostureConfigGkehubV1alpha.fromMap,
      ),
    );
  }
}
