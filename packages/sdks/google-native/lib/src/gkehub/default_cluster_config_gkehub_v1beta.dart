// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_config_gkehub_v1beta.dart';
import 'security_posture_config_gkehub_v1beta.dart';

/// DefaultClusterConfig describes the default cluster configurations to be applied to all clusters born-in-fleet.
class const DefaultClusterConfigGkehubV1beta({
  /// Optional. Enable/Disable binary authorization features for the cluster.
  final pulumi.Input<BinaryAuthorizationConfigGkehubV1beta?>?
  binaryAuthorizationConfig,

  /// Enable/Disable Security Posture features for the cluster.
  final pulumi.Input<SecurityPostureConfigGkehubV1beta?>? securityPostureConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryAuthorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationConfigGkehubV1beta,
            Map<String, dynamic>
          >(binaryAuthorizationConfig, (value) => value.toMap()),
      'securityPostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfigGkehubV1beta,
            Map<String, dynamic>
          >(securityPostureConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryAuthorizationConfig: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorizationConfig'],
        BinaryAuthorizationConfigGkehubV1beta.fromMap,
      ),
      securityPostureConfig: pulumi.decodeOptionalObjectInput(
        map['securityPostureConfig'],
        SecurityPostureConfigGkehubV1beta.fromMap,
      ),
    );
  }
}
