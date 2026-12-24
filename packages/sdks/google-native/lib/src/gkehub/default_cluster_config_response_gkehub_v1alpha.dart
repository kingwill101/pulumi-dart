// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_config_response_gkehub_v1alpha.dart';
import 'security_posture_config_response_gkehub_v1alpha.dart';

/// DefaultClusterConfig describes the default cluster configurations to be applied to all clusters born-in-fleet.
class const DefaultClusterConfigResponseGkehubV1alpha({
  /// Optional. Enable/Disable binary authorization features for the cluster.
  required final pulumi.Input<BinaryAuthorizationConfigResponseGkehubV1alpha>
  binaryAuthorizationConfig,

  /// Enable/Disable Security Posture features for the cluster.
  required final pulumi.Input<SecurityPostureConfigResponseGkehubV1alpha>
  securityPostureConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryAuthorizationConfig':
          pulumi.Input.mapInputValue<
            BinaryAuthorizationConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(binaryAuthorizationConfig, (value) => value.toMap()),
      'securityPostureConfig':
          pulumi.Input.mapInputValue<
            SecurityPostureConfigResponseGkehubV1alpha,
            Map<String, dynamic>
          >(securityPostureConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryAuthorizationConfig: pulumi.decodeObjectInput(
        map['binaryAuthorizationConfig'],
        BinaryAuthorizationConfigResponseGkehubV1alpha.fromMap,
      ),
      securityPostureConfig: pulumi.decodeObjectInput(
        map['securityPostureConfig'],
        SecurityPostureConfigResponseGkehubV1alpha.fromMap,
      ),
    );
  }
}
