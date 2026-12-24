// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_configuration_argo_cd_aws_idc.dart';
import 'capability_configuration_argo_cd_network_access.dart';
import 'capability_configuration_argo_cd_rbac_role_mapping.dart';

class const CapabilityConfigurationArgoCd({
  /// AWS IAM Identity Center configuration. See `awsIdc` below.
  required final pulumi.Input<CapabilityConfigurationArgoCdAwsIdc> awsIdc,

  /// Kubernetes namespace for ArgoCD.
  final pulumi.Input<String?>? namespace,

  /// Network access configuration. See `networkAccess` below.
  final pulumi.Input<CapabilityConfigurationArgoCdNetworkAccess?>?
  networkAccess,

  /// RBAC role mappings. See `rbacRoleMapping` below.
  final pulumi.Input<List<CapabilityConfigurationArgoCdRbacRoleMapping>?>?
  rbacRoleMappings,

  /// URL of the Argo CD server.
  final pulumi.Input<String?>? serverUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIdc':
          pulumi.Input.mapInputValue<
            CapabilityConfigurationArgoCdAwsIdc,
            Map<String, dynamic>
          >(awsIdc, (value) => value.toMap()),
      'namespace': ?namespace,
      'networkAccess':
          ?pulumi.Input.mapOptionalInputValue<
            CapabilityConfigurationArgoCdNetworkAccess,
            Map<String, dynamic>
          >(networkAccess, (value) => value.toMap()),
      'rbacRoleMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<CapabilityConfigurationArgoCdRbacRoleMapping>,
            List<Map<String, dynamic>>
          >(
            rbacRoleMappings,
            (value) =>
                pulumi.Input.encodeList<
                  CapabilityConfigurationArgoCdRbacRoleMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serverUrl': ?serverUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIdc: pulumi.decodeObjectInput(
        map['awsIdc'],
        CapabilityConfigurationArgoCdAwsIdc.fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      networkAccess: pulumi.decodeOptionalObjectInput(
        map['networkAccess'],
        CapabilityConfigurationArgoCdNetworkAccess.fromMap,
      ),
      rbacRoleMappings: pulumi.decodeOptionalInput(
        map['rbacRoleMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          CapabilityConfigurationArgoCdRbacRoleMapping.fromMap,
        ),
      ),
      serverUrl: pulumi.decodeOptionalInput(
        map['serverUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
