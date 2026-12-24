// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_group_manager_instance_flexibility_policy_instance_selection_disk.dart';

class const GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection({
  /// List of disks to be attached to the instances created from this selection.
  required final pulumi.Input<
    List<
      GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk
    >
  >
  disks,

  /// Full machine-type names, e.g. "n1-standard-16"
  required final pulumi.Input<List<String>> machineTypes,

  /// Name of the minimum CPU platform to be used by this instance selection. e.g. 'Intel Ice Lake'
  required final pulumi.Input<String> minCpuPlatform,

  /// The name of the instance group. Either `name` or `selfLink` must be provided.
  required final pulumi.Input<String> name,

  /// Preference of this instance selection. Lower number means higher preference. MIG will first try to create a VM based on the machine-type with lowest rank and fallback to next rank based on availability. Machine types and instance selections with the same rank have the same preference.
  required final pulumi.Input<int> rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          pulumi.Input.mapInputValue<
            List<
              GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk
            >,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'machineTypes': machineTypes,
      'minCpuPlatform': minCpuPlatform,
      'name': name,
      'rank': rank,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk
              .fromMap,
        ),
      ),
      machineTypes: pulumi.decodeInput(
        map['machineTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeInput(map['rank'], pulumi.decodeInt),
    );
  }
}
