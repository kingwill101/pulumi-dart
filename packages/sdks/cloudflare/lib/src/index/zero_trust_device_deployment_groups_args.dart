// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_device_deployment_groups_version_config.dart';

/// {@template pulumi_index_zero_trust_device_deployment_groups_zero_trust_device_deployment_groups_args_doc}
/// The set of arguments for ZeroTrustDeviceDeploymentGroups.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_device_deployment_groups_zero_trust_device_deployment_groups_args_doc}
class const ZeroTrustDeviceDeploymentGroupsArgs({
  required final pulumi.Input<String> accountId,

  /// A user-friendly name for the deployment group.
  required final pulumi.Input<String> name,

  /// Contains an optional list of policy IDs assigned to a group.
  final pulumi.Input<List<String>?>? policyIds,

  /// Contains at least one version configuration.
  required final pulumi.Input<
    List<ZeroTrustDeviceDeploymentGroupsVersionConfig>
  >
  versionConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': name,
      'policyIds': ?policyIds,
      'versionConfigs':
          pulumi.Input.mapInputValue<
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
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyIds: pulumi.decodeOptionalInput(
        map['policyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      versionConfigs: pulumi.decodeInput(
        map['versionConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDeviceDeploymentGroupsVersionConfig.fromMap,
        ),
      ),
    );
  }
}
