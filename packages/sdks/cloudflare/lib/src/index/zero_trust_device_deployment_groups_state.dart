// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_deployment_groups_version_config.dart';

/// Input properties used for looking up and filtering ZeroTrustDeviceDeploymentGroups resources.
class const ZeroTrustDeviceDeploymentGroupsState({
  final pulumi.Input<String?>? accountId,

  /// The RFC3339Nano timestamp when the deployment group was created.
  final pulumi.Input<String?>? createdAt,

  /// A user-friendly name for the deployment group.
  final pulumi.Input<String?>? name,

  /// Contains an optional list of policy IDs assigned to a group.
  final pulumi.Input<List<String>?>? policyIds,

  /// The RFC3339Nano timestamp when the deployment group was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// Contains at least one version configuration.
  final pulumi.Input<List<ZeroTrustDeviceDeploymentGroupsVersionConfig>?>?
  versionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdAt': ?createdAt,
      'name': ?name,
      'policyIds': ?policyIds,
      'updatedAt': ?updatedAt,
      'versionConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDeviceDeploymentGroupsVersionConfig>,
            List<Map<String, dynamic>>
          >(
            versionConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDeviceDeploymentGroupsVersionConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyIds: pulumi.decodeOptionalInput(
        map['policyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      versionConfigs: pulumi.decodeOptionalInput(
        map['versionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceDeploymentGroupsVersionConfig.fromMap,
        ),
      ),
    );
  }
}
