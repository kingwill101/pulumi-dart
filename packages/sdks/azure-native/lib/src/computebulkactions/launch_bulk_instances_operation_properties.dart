// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_profile.dart';
import 'priority_profile.dart';
import 'retry_policy.dart';
import 'vm_size_profile.dart';
import 'vmattributes.dart';
import 'zone_allocation_policy.dart';

/// Details of the LaunchBulkInstancesOperation.
class const LaunchBulkInstancesOperationProperties({
  /// Total capacity to achieve. It can be in terms of VMs or vCPUs.
  required final pulumi.Input<int> capacity,

  /// Specifies capacity type for launching instances. It can be in terms of VMs or vCPUs.
  final pulumi.Input<dynamic>? capacityType,

  /// Compute Profile to configure the Virtual Machines.
  required final pulumi.Input<ComputeProfile> computeProfile,

  /// Configuration Options for Regular or Spot instances in LaunchBulkInstancesOperation.
  required final pulumi.Input<PriorityProfile> priorityProfile,

  /// Retry policy the user can pass
  final pulumi.Input<RetryPolicy?>? retryPolicy,

  /// Attributes to launch instances.
  final pulumi.Input<VMAttributes?>? vmAttributes,

  /// List of VM sizes supported for LaunchBulkInstancesOperation
  final pulumi.Input<List<VmSizeProfile>?>? vmSizesProfile,

  /// Zone Allocation Policy for launching instances.
  final pulumi.Input<ZoneAllocationPolicy?>? zoneAllocationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'capacityType': ?capacityType,
      'computeProfile':
          pulumi.Input.mapInputValue<ComputeProfile, Map<String, dynamic>>(
            computeProfile,
            (value) => value.toMap(),
          ),
      'priorityProfile':
          pulumi.Input.mapInputValue<PriorityProfile, Map<String, dynamic>>(
            priorityProfile,
            (value) => value.toMap(),
          ),
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicy,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'vmAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributes,
            Map<String, dynamic>
          >(vmAttributes, (value) => value.toMap()),
      'vmSizesProfile':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmSizeProfile>,
            List<Map<String, dynamic>>
          >(
            vmSizesProfile,
            (value) =>
                pulumi.Input.encodeList<VmSizeProfile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'zoneAllocationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneAllocationPolicy,
            Map<String, dynamic>
          >(zoneAllocationPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      capacityType: pulumi.decodeOptionalInput(
        map['capacityType'],
        (value) => value,
      ),
      computeProfile: pulumi.decodeObjectInput(
        map['computeProfile'],
        ComputeProfile.fromMap,
      ),
      priorityProfile: pulumi.decodeObjectInput(
        map['priorityProfile'],
        PriorityProfile.fromMap,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicy.fromMap,
      ),
      vmAttributes: pulumi.decodeOptionalObjectInput(
        map['vmAttributes'],
        VMAttributes.fromMap,
      ),
      vmSizesProfile: pulumi.decodeOptionalInput(
        map['vmSizesProfile'],
        (value) => pulumi.decodeObjectList(value, VmSizeProfile.fromMap),
      ),
      zoneAllocationPolicy: pulumi.decodeOptionalObjectInput(
        map['zoneAllocationPolicy'],
        ZoneAllocationPolicy.fromMap,
      ),
    );
  }
}
