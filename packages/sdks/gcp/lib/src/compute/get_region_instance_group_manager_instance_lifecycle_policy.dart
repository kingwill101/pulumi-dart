// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_manager_instance_lifecycle_policy_on_repair.dart';

class const GetRegionInstanceGroupManagerInstanceLifecyclePolicy({
  /// Specifies the action that a MIG performs on a failed VM. If the value of the "onFailedHealthCheck" field is DEFAULT_ACTION, then the same action also applies to the VMs on which your application fails a health check. Valid values are: REPAIR, DO_NOTHING. If REPAIR (default), then MIG automatically repairs a failed VM by recreating it. For more information, see about repairing VMs in a MIG. If DO_NOTHING, then MIG does not repair a failed VM.
  required final pulumi.Input<String> defaultActionOnFailure,

  /// Specifies whether to apply the group's latest configuration when repairing a VM. Valid options are: YES, NO. If YES and you updated the group's instance template or per-instance configurations after the VM was created, then these changes are applied when VM is repaired. If NO (default), then updates are applied in accordance with the group's update policy type.
  required final pulumi.Input<String> forceUpdateOnRepair,

  /// Specifies the action that a MIG performs on an unhealthy VM. A VM is marked as unhealthy when the application running on that VM fails a health check. Valid values are: DEFAULT_ACTION, DO_NOTHING, REPAIR. If DEFAULT_ACTION (default), then MIG uses the same action configured for the  "defaultActionOnFailure" field. If DO_NOTHING, then MIG does not repair unhealthy VM. If REPAIR, then MIG automatically repairs an unhealthy VM by recreating it.
  required final pulumi.Input<String> onFailedHealthCheck,

  /// Configuration for VM repairs in the MIG.
  required final pulumi.Input<
    List<GetRegionInstanceGroupManagerInstanceLifecyclePolicyOnRepair>
  >
  onRepairs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultActionOnFailure': defaultActionOnFailure,
      'forceUpdateOnRepair': forceUpdateOnRepair,
      'onFailedHealthCheck': onFailedHealthCheck,
      'onRepairs':
          pulumi.Input.mapInputValue<
            List<GetRegionInstanceGroupManagerInstanceLifecyclePolicyOnRepair>,
            List<Map<String, dynamic>>
          >(
            onRepairs,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceGroupManagerInstanceLifecyclePolicyOnRepair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultActionOnFailure: pulumi.decodeInput(
        map['defaultActionOnFailure'],
        pulumi.decodeString,
      ),
      forceUpdateOnRepair: pulumi.decodeInput(
        map['forceUpdateOnRepair'],
        pulumi.decodeString,
      ),
      onFailedHealthCheck: pulumi.decodeInput(
        map['onFailedHealthCheck'],
        pulumi.decodeString,
      ),
      onRepairs: pulumi.decodeInput(
        map['onRepairs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerInstanceLifecyclePolicyOnRepair.fromMap,
        ),
      ),
    );
  }
}
