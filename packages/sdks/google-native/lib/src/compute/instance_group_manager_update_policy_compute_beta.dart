// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fixed_or_percent_compute_beta.dart';
import 'instance_group_manager_update_policy_instance_redistribution_type_compute_beta.dart';
import 'instance_group_manager_update_policy_minimal_action_compute_beta.dart';
import 'instance_group_manager_update_policy_most_disruptive_allowed_action_compute_beta.dart';
import 'instance_group_manager_update_policy_replacement_method_compute_beta.dart';
import 'instance_group_manager_update_policy_type_compute_beta.dart';

class const InstanceGroupManagerUpdatePolicyComputeBeta({
  /// The instance redistribution policy for regional managed instance groups. Valid values are: - PROACTIVE (default): The group attempts to maintain an even distribution of VM instances across zones in the region. - NONE: For non-autoscaled groups, proactive redistribution is disabled.
  final pulumi.Input<
    InstanceGroupManagerUpdatePolicyInstanceRedistributionTypeComputeBeta?
  >?
  instanceRedistributionType,

  /// The maximum number of instances that can be created above the specified targetSize during the update process. This value can be either a fixed number or, if the group has 10 or more instances, a percentage. If you set a percentage, the number of instances is rounded if necessary. The default value for maxSurge is a fixed value equal to the number of zones in which the managed instance group operates. At least one of either maxSurge or maxUnavailable must be greater than 0. Learn more about maxSurge.
  final pulumi.Input<FixedOrPercentComputeBeta?>? maxSurge,

  /// The maximum number of instances that can be unavailable during the update process. An instance is considered available if all of the following conditions are satisfied: - The instance's status is RUNNING. - If there is a health check on the instance group, the instance's health check status must be HEALTHY at least once. If there is no health check on the group, then the instance only needs to have a status of RUNNING to be considered available. This value can be either a fixed number or, if the group has 10 or more instances, a percentage. If you set a percentage, the number of instances is rounded if necessary. The default value for maxUnavailable is a fixed value equal to the number of zones in which the managed instance group operates. At least one of either maxSurge or maxUnavailable must be greater than 0. Learn more about maxUnavailable.
  final pulumi.Input<FixedOrPercentComputeBeta?>? maxUnavailable,

  /// Minimum number of seconds to wait for after a newly created instance becomes available. This value must be from range [0, 3600].
  final pulumi.Input<int?>? minReadySec,

  /// Minimal action to be taken on an instance. Use this option to minimize disruption as much as possible or to apply a more disruptive action than is necessary. - To limit disruption as much as possible, set the minimal action to REFRESH. If your update requires a more disruptive action, Compute Engine performs the necessary action to execute the update. - To apply a more disruptive action than is strictly necessary, set the minimal action to RESTART or REPLACE. For example, Compute Engine does not need to restart a VM to change its metadata. But if your application reads instance metadata only when a VM is restarted, you can set the minimal action to RESTART in order to pick up metadata changes.
  final pulumi.Input<InstanceGroupManagerUpdatePolicyMinimalActionComputeBeta?>?
  minimalAction,

  /// Most disruptive action that is allowed to be taken on an instance. You can specify either NONE to forbid any actions, REFRESH to avoid restarting the VM and to limit disruption as much as possible. RESTART to allow actions that can be applied without instance replacing or REPLACE to allow all possible actions. If the Updater determines that the minimal update action needed is more disruptive than most disruptive allowed action you specify it will not perform the update at all.
  final pulumi.Input<
    InstanceGroupManagerUpdatePolicyMostDisruptiveAllowedActionComputeBeta?
  >?
  mostDisruptiveAllowedAction,

  /// What action should be used to replace instances. See minimal_action.REPLACE
  final pulumi.Input<
    InstanceGroupManagerUpdatePolicyReplacementMethodComputeBeta?
  >?
  replacementMethod,

  /// The type of update process. You can specify either PROACTIVE so that the MIG automatically updates VMs to the latest configurations or OPPORTUNISTIC so that you can select the VMs that you want to update.
  final pulumi.Input<InstanceGroupManagerUpdatePolicyTypeComputeBeta?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instanceRedistributionType':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicyInstanceRedistributionTypeComputeBeta,
            String
          >(instanceRedistributionType, (value) => value.wireValue),
      'maxSurge':
          ?pulumi.Input.mapOptionalInputValue<
            FixedOrPercentComputeBeta,
            Map<String, dynamic>
          >(maxSurge, (value) => value.toMap()),
      'maxUnavailable':
          ?pulumi.Input.mapOptionalInputValue<
            FixedOrPercentComputeBeta,
            Map<String, dynamic>
          >(maxUnavailable, (value) => value.toMap()),
      'minReadySec': ?minReadySec,
      'minimalAction':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicyMinimalActionComputeBeta,
            String
          >(minimalAction, (value) => value.wireValue),
      'mostDisruptiveAllowedAction':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicyMostDisruptiveAllowedActionComputeBeta,
            String
          >(mostDisruptiveAllowedAction, (value) => value.wireValue),
      'replacementMethod':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicyReplacementMethodComputeBeta,
            String
          >(replacementMethod, (value) => value.wireValue),
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerUpdatePolicyTypeComputeBeta,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instanceRedistributionType: pulumi.decodeEnumOptionalInput(
        map['instanceRedistributionType'],
        InstanceGroupManagerUpdatePolicyInstanceRedistributionTypeComputeBeta
            .fromValue,
      ),
      maxSurge: pulumi.decodeOptionalObjectInput(
        map['maxSurge'],
        FixedOrPercentComputeBeta.fromMap,
      ),
      maxUnavailable: pulumi.decodeOptionalObjectInput(
        map['maxUnavailable'],
        FixedOrPercentComputeBeta.fromMap,
      ),
      minReadySec: pulumi.decodeOptionalInput(
        map['minReadySec'],
        pulumi.decodeInt,
      ),
      minimalAction: pulumi.decodeEnumOptionalInput(
        map['minimalAction'],
        InstanceGroupManagerUpdatePolicyMinimalActionComputeBeta.fromValue,
      ),
      mostDisruptiveAllowedAction: pulumi.decodeEnumOptionalInput(
        map['mostDisruptiveAllowedAction'],
        InstanceGroupManagerUpdatePolicyMostDisruptiveAllowedActionComputeBeta
            .fromValue,
      ),
      replacementMethod: pulumi.decodeEnumOptionalInput(
        map['replacementMethod'],
        InstanceGroupManagerUpdatePolicyReplacementMethodComputeBeta.fromValue,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        InstanceGroupManagerUpdatePolicyTypeComputeBeta.fromValue,
      ),
    );
  }
}
