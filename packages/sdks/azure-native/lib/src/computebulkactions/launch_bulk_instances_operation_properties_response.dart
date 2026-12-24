// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_profile_response.dart';
import 'priority_profile_response.dart';
import 'retry_policy_response.dart';
import 'vm_size_profile_response.dart';
import 'vmattributes_response.dart';
import 'zone_allocation_policy_response.dart';

/// Details of the LaunchBulkInstancesOperation.
class const LaunchBulkInstancesOperationPropertiesResponse({
  /// Total capacity to achieve. It can be in terms of VMs or vCPUs.
  required final pulumi.Input<int> capacity,

  /// Specifies capacity type for launching instances. It can be in terms of VMs or vCPUs.
  final pulumi.Input<String?>? capacityType,

  /// Compute Profile to configure the Virtual Machines.
  required final pulumi.Input<ComputeProfileResponse> computeProfile,

  /// Configuration Options for Regular or Spot instances in LaunchBulkInstancesOperation.
  required final pulumi.Input<PriorityProfileResponse> priorityProfile,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Retry policy the user can pass
  final pulumi.Input<RetryPolicyResponse?>? retryPolicy,

  /// Attributes to launch instances.
  final pulumi.Input<VMAttributesResponse?>? vmAttributes,

  /// List of VM sizes supported for LaunchBulkInstancesOperation
  final pulumi.Input<List<VmSizeProfileResponse>?>? vmSizesProfile,

  /// Zone Allocation Policy for launching instances.
  final pulumi.Input<ZoneAllocationPolicyResponse?>? zoneAllocationPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': capacity,
      'capacityType': ?capacityType,
      'computeProfile':
          pulumi.Input.mapInputValue<
            ComputeProfileResponse,
            Map<String, dynamic>
          >(computeProfile, (value) => value.toMap()),
      'priorityProfile':
          pulumi.Input.mapInputValue<
            PriorityProfileResponse,
            Map<String, dynamic>
          >(priorityProfile, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'retryPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            RetryPolicyResponse,
            Map<String, dynamic>
          >(retryPolicy, (value) => value.toMap()),
      'vmAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            VMAttributesResponse,
            Map<String, dynamic>
          >(vmAttributes, (value) => value.toMap()),
      'vmSizesProfile':
          ?pulumi.Input.mapOptionalInputValue<
            List<VmSizeProfileResponse>,
            List<Map<String, dynamic>>
          >(
            vmSizesProfile,
            (value) =>
                pulumi.Input.encodeList<
                  VmSizeProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneAllocationPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneAllocationPolicyResponse,
            Map<String, dynamic>
          >(zoneAllocationPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      capacityType: pulumi.decodeOptionalInput(
        map['capacityType'],
        pulumi.decodeString,
      ),
      computeProfile: pulumi.decodeObjectInput(
        map['computeProfile'],
        ComputeProfileResponse.fromMap,
      ),
      priorityProfile: pulumi.decodeObjectInput(
        map['priorityProfile'],
        PriorityProfileResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retryPolicy: pulumi.decodeOptionalObjectInput(
        map['retryPolicy'],
        RetryPolicyResponse.fromMap,
      ),
      vmAttributes: pulumi.decodeOptionalObjectInput(
        map['vmAttributes'],
        VMAttributesResponse.fromMap,
      ),
      vmSizesProfile: pulumi.decodeOptionalInput(
        map['vmSizesProfile'],
        (value) =>
            pulumi.decodeObjectList(value, VmSizeProfileResponse.fromMap),
      ),
      zoneAllocationPolicy: pulumi.decodeOptionalObjectInput(
        map['zoneAllocationPolicy'],
        ZoneAllocationPolicyResponse.fromMap,
      ),
    );
  }
}
