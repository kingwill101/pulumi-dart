// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_device_deployment_groups_version_config.dart';

/// Result data returned by getZeroTrustDeviceDeploymentGroups.
class const GetZeroTrustDeviceDeploymentGroupsResult({
  final String? accountId,

  /// The RFC3339Nano timestamp when the deployment group was created.
  final String? createdAt,
  final String? groupId,

  /// The ID of this resource.
  final String? id,

  /// A user-friendly name for the deployment group.
  final String? name,

  /// Contains a list of policy IDs assigned to this deployment group.
  final List<String>? policyIds,

  /// The RFC3339Nano timestamp when the deployment group was last updated.
  final String? updatedAt,

  /// Contains version configurations for different target environments.
  final List<GetZeroTrustDeviceDeploymentGroupsVersionConfig>? versionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'groupId': ?groupId,
      'id': ?id,
      'name': ?name,
      'policyIds': ?policyIds,
      'updatedAt': ?updatedAt,
      'versionConfigs': ?switch (versionConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDeviceDeploymentGroupsVersionConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyIds: pulumi.decodeOptional(
        map['policyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      versionConfigs: pulumi.decodeOptional(
        map['versionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDeviceDeploymentGroupsVersionConfig.fromMap,
        ),
      ),
    );
  }
}
