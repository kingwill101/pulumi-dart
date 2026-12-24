// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'binary_authorization_config.dart';
import 'security_posture_config.dart';

/// DefaultClusterConfig describes the default cluster configurations to be applied to all clusters born-in-fleet.
class const DefaultClusterConfig({
  /// Optional. Enable/Disable binary authorization features for the cluster.
  final pulumi.Input<BinaryAuthorizationConfig?>? binaryAuthorizationConfig,

  /// Enable/Disable Security Posture features for the cluster.
  final pulumi.Input<SecurityPostureConfig?>? securityPostureConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryAuthorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryAuthorizationConfig,
            Map<String, dynamic>
          >(binaryAuthorizationConfig, (value) => value.toMap()),
      'securityPostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPostureConfig,
            Map<String, dynamic>
          >(securityPostureConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryAuthorizationConfig: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorizationConfig'],
        BinaryAuthorizationConfig.fromMap,
      ),
      securityPostureConfig: pulumi.decodeOptionalObjectInput(
        map['securityPostureConfig'],
        SecurityPostureConfig.fromMap,
      ),
    );
  }
}
