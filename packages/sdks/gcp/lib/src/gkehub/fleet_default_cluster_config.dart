// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_default_cluster_config_binary_authorization_config.dart';
import 'fleet_default_cluster_config_compliance_posture_config.dart';
import 'fleet_default_cluster_config_security_posture_config.dart';

class const FleetDefaultClusterConfig({
  /// Enable/Disable binary authorization features for the cluster.
  /// Structure is documented below.
  final pulumi.Input<FleetDefaultClusterConfigBinaryAuthorizationConfig?>?
  binaryAuthorizationConfig,

  /// Enable/Disable Compliance Posture features for the cluster.
  /// Structure is documented below.
  final pulumi.Input<FleetDefaultClusterConfigCompliancePostureConfig?>?
  compliancePostureConfig,

  /// Enable/Disable Security Posture features for the cluster.
  /// Structure is documented below.
  final pulumi.Input<FleetDefaultClusterConfigSecurityPostureConfig?>?
  securityPostureConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'binaryAuthorizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetDefaultClusterConfigBinaryAuthorizationConfig,
            Map<String, dynamic>
          >(binaryAuthorizationConfig, (value) => value.toMap()),
      'compliancePostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetDefaultClusterConfigCompliancePostureConfig,
            Map<String, dynamic>
          >(compliancePostureConfig, (value) => value.toMap()),
      'securityPostureConfig':
          ?pulumi.Input.mapOptionalInputValue<
            FleetDefaultClusterConfigSecurityPostureConfig,
            Map<String, dynamic>
          >(securityPostureConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      binaryAuthorizationConfig: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorizationConfig'],
        FleetDefaultClusterConfigBinaryAuthorizationConfig.fromMap,
      ),
      compliancePostureConfig: pulumi.decodeOptionalObjectInput(
        map['compliancePostureConfig'],
        FleetDefaultClusterConfigCompliancePostureConfig.fromMap,
      ),
      securityPostureConfig: pulumi.decodeOptionalObjectInput(
        map['securityPostureConfig'],
        FleetDefaultClusterConfigSecurityPostureConfig.fromMap,
      ),
    );
  }
}
