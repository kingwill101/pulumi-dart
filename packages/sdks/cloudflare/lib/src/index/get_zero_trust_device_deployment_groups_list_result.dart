// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_deployment_groups_list_result_version_config.dart';

class const GetZeroTrustDeviceDeploymentGroupsListResult({
  /// The RFC3339Nano timestamp when the deployment group was created.
  required final pulumi.Input<String> createdAt,

  /// The ID of the deployment group.
  required final pulumi.Input<String> id,

  /// A user-friendly name for the deployment group.
  required final pulumi.Input<String> name,

  /// Contains a list of policy IDs assigned to this deployment group.
  required final pulumi.Input<List<String>> policyIds,

  /// The RFC3339Nano timestamp when the deployment group was last updated.
  required final pulumi.Input<String> updatedAt,

  /// Contains version configurations for different target environments.
  required final pulumi.Input<
    List<GetZeroTrustDeviceDeploymentGroupsListResultVersionConfig>
  >
  versionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'id': id,
      'name': name,
      'policyIds': policyIds,
      'updatedAt': updatedAt,
      'versionConfigs':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDeviceDeploymentGroupsListResultVersionConfig>,
            List<Map<String, dynamic>>
          >(
            versionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDeviceDeploymentGroupsListResultVersionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyIds: pulumi.decodeInput(
        map['policyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      versionConfigs: pulumi.decodeInput(
        map['versionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceDeploymentGroupsListResultVersionConfig.fromMap,
        ),
      ),
    );
  }
}
