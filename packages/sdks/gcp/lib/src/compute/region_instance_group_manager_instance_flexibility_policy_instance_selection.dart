// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_instance_group_manager_instance_flexibility_policy_instance_selection_disk.dart';

class const RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelection({
  /// List of disks to be attached to the instances created from this selection.
  final pulumi.Input<
    List<
      RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk
    >?
  >?
  disks,

  /// Full machine-type names, e.g. "n1-standard-16"
  required final pulumi.Input<List<String>> machineTypes,

  /// Name of the minimum CPU platform to be used by this instance selection. e.g. 'Intel Ice Lake'
  final pulumi.Input<String?>? minCpuPlatform,

  /// The name of the instance group manager. Must be 1-63
  /// characters long and comply with
  /// [RFC1035](https://www.ietf.org/rfc/rfc1035.txt). Supported characters
  /// include lowercase letters, numbers, and hyphens.
  required final pulumi.Input<String> name,

  /// Preference of this instance selection. Lower number means higher preference. MIG will first try to create a VM based on the machine-type with lowest rank and fallback to next rank based on availability. Machine types and instance selections with the same rank have the same preference.
  final pulumi.Input<int?>? rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk
            >,
            List<Map<String, dynamic>>
          >(
            disks,
            (value) =>
                pulumi.Input.encodeList<
                  RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'machineTypes': machineTypes,
      'minCpuPlatform': ?minCpuPlatform,
      'name': name,
      'rank': ?rank,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disks: pulumi.decodeOptionalInput(
        map['disks'],
        (value) => pulumi.decodeObjectList(
          value,
          RegionInstanceGroupManagerInstanceFlexibilityPolicyInstanceSelectionDisk
              .fromMap,
        ),
      ),
      machineTypes: pulumi.decodeInput(
        map['machineTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      minCpuPlatform: pulumi.decodeOptionalInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
    );
  }
}
