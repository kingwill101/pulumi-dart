// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_accelerator_count.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_accelerator_total_memory_mib.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_baseline_ebs_bandwidth_mbp.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_memory_gib_per_vcpus.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_memory_mib.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_network_bandwidth_gbp.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_network_interface_count.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_total_local_storage_gb.dart';
import 'get_group_mixed_instances_policy_launch_template_override_instance_requirement_vcpu_count.dart';

class const GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirement({
  /// List of objects describing the minimum and maximum number of accelerators for an instance type.
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorCount
    >
  >
  acceleratorCounts,

  /// List of accelerator manufacturer names.
  required final pulumi.Input<List<String>> acceleratorManufacturers,

  /// List of accelerator names.
  required final pulumi.Input<List<String>> acceleratorNames,

  /// List of objects describing the minimum and maximum total memory of the accelerators.
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorTotalMemoryMib
    >
  >
  acceleratorTotalMemoryMibs,

  /// List of accelerator types.
  required final pulumi.Input<List<String>> acceleratorTypes,

  /// List of instance types to apply the specified attributes against.
  required final pulumi.Input<List<String>> allowedInstanceTypes,

  /// Whether bare metal instances are included, excluded, or required.
  required final pulumi.Input<String> bareMetal,

  /// List of objects describing the minimum and maximum baseline EBS bandwidth (Mbps).
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementBaselineEbsBandwidthMbp
    >
  >
  baselineEbsBandwidthMbps,

  /// Whether burstable performance instance types are included, excluded, or required.
  required final pulumi.Input<String> burstablePerformance,

  /// List of CPU manufacturer names.
  required final pulumi.Input<List<String>> cpuManufacturers,

  /// List of excluded instance types.
  required final pulumi.Input<List<String>> excludedInstanceTypes,

  /// List of instance generation names.
  required final pulumi.Input<List<String>> instanceGenerations,

  /// Whether instance types with instance store volumes are included, excluded, or required.
  required final pulumi.Input<String> localStorage,

  /// List of local storage type names.
  required final pulumi.Input<List<String>> localStorageTypes,

  /// Price protection threshold for Spot Instances.
  required final pulumi.Input<int>
  maxSpotPriceAsPercentageOfOptimalOnDemandPrice,

  /// List of objects describing the minimum and maximum amount of memory (GiB) per vCPU.
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryGibPerVcpus
    >
  >
  memoryGibPerVcpus,

  /// List of objects describing the minimum and maximum amount of memory (MiB).
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryMib
    >
  >
  memoryMibs,

  /// List of objects describing the minimum and maximum amount of network bandwidth (Gbps).
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkBandwidthGbp
    >
  >
  networkBandwidthGbps,

  /// List of objects describing the minimum and maximum amount of network interfaces.
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkInterfaceCount
    >
  >
  networkInterfaceCounts,

  /// Price protection threshold for On-Demand Instances.
  required final pulumi.Input<int> onDemandMaxPricePercentageOverLowestPrice,

  /// Whether instance types must support On-Demand Instance Hibernation.
  required final pulumi.Input<bool> requireHibernateSupport,

  /// Price protection threshold for Spot Instances.
  required final pulumi.Input<int> spotMaxPricePercentageOverLowestPrice,

  /// List of objects describing the minimum and maximum total storage (GB).
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementTotalLocalStorageGb
    >
  >
  totalLocalStorageGbs,

  /// List of objects describing the minimum and maximum number of vCPUs.
  required final pulumi.Input<
    List<
      GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementVcpuCount
    >
  >
  vcpuCounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCounts':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorCount
            >,
            List<Map<String, dynamic>>
          >(
            acceleratorCounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorCount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acceleratorManufacturers': acceleratorManufacturers,
      'acceleratorNames': acceleratorNames,
      'acceleratorTotalMemoryMibs':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorTotalMemoryMib
            >,
            List<Map<String, dynamic>>
          >(
            acceleratorTotalMemoryMibs,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorTotalMemoryMib,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acceleratorTypes': acceleratorTypes,
      'allowedInstanceTypes': allowedInstanceTypes,
      'bareMetal': bareMetal,
      'baselineEbsBandwidthMbps':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementBaselineEbsBandwidthMbp
            >,
            List<Map<String, dynamic>>
          >(
            baselineEbsBandwidthMbps,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementBaselineEbsBandwidthMbp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'burstablePerformance': burstablePerformance,
      'cpuManufacturers': cpuManufacturers,
      'excludedInstanceTypes': excludedInstanceTypes,
      'instanceGenerations': instanceGenerations,
      'localStorage': localStorage,
      'localStorageTypes': localStorageTypes,
      'maxSpotPriceAsPercentageOfOptimalOnDemandPrice':
          maxSpotPriceAsPercentageOfOptimalOnDemandPrice,
      'memoryGibPerVcpus':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryGibPerVcpus
            >,
            List<Map<String, dynamic>>
          >(
            memoryGibPerVcpus,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryGibPerVcpus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryMibs':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryMib
            >,
            List<Map<String, dynamic>>
          >(
            memoryMibs,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryMib,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkBandwidthGbps':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkBandwidthGbp
            >,
            List<Map<String, dynamic>>
          >(
            networkBandwidthGbps,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkBandwidthGbp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaceCounts':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkInterfaceCount
            >,
            List<Map<String, dynamic>>
          >(
            networkInterfaceCounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkInterfaceCount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'onDemandMaxPricePercentageOverLowestPrice':
          onDemandMaxPricePercentageOverLowestPrice,
      'requireHibernateSupport': requireHibernateSupport,
      'spotMaxPricePercentageOverLowestPrice':
          spotMaxPricePercentageOverLowestPrice,
      'totalLocalStorageGbs':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementTotalLocalStorageGb
            >,
            List<Map<String, dynamic>>
          >(
            totalLocalStorageGbs,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementTotalLocalStorageGb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vcpuCounts':
          pulumi.Input.mapInputValue<
            List<
              GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementVcpuCount
            >,
            List<Map<String, dynamic>>
          >(
            vcpuCounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementVcpuCount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCounts: pulumi.decodeInput(
        map['acceleratorCounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorCount
              .fromMap,
        ),
      ),
      acceleratorManufacturers: pulumi.decodeInput(
        map['acceleratorManufacturers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      acceleratorNames: pulumi.decodeInput(
        map['acceleratorNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      acceleratorTotalMemoryMibs: pulumi.decodeInput(
        map['acceleratorTotalMemoryMibs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementAcceleratorTotalMemoryMib
              .fromMap,
        ),
      ),
      acceleratorTypes: pulumi.decodeInput(
        map['acceleratorTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedInstanceTypes: pulumi.decodeInput(
        map['allowedInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bareMetal: pulumi.decodeInput(map['bareMetal'], pulumi.decodeString),
      baselineEbsBandwidthMbps: pulumi.decodeInput(
        map['baselineEbsBandwidthMbps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementBaselineEbsBandwidthMbp
              .fromMap,
        ),
      ),
      burstablePerformance: pulumi.decodeInput(
        map['burstablePerformance'],
        pulumi.decodeString,
      ),
      cpuManufacturers: pulumi.decodeInput(
        map['cpuManufacturers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedInstanceTypes: pulumi.decodeInput(
        map['excludedInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceGenerations: pulumi.decodeInput(
        map['instanceGenerations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localStorage: pulumi.decodeInput(
        map['localStorage'],
        pulumi.decodeString,
      ),
      localStorageTypes: pulumi.decodeInput(
        map['localStorageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxSpotPriceAsPercentageOfOptimalOnDemandPrice: pulumi.decodeInput(
        map['maxSpotPriceAsPercentageOfOptimalOnDemandPrice'],
        pulumi.decodeInt,
      ),
      memoryGibPerVcpus: pulumi.decodeInput(
        map['memoryGibPerVcpus'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryGibPerVcpus
              .fromMap,
        ),
      ),
      memoryMibs: pulumi.decodeInput(
        map['memoryMibs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementMemoryMib
              .fromMap,
        ),
      ),
      networkBandwidthGbps: pulumi.decodeInput(
        map['networkBandwidthGbps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkBandwidthGbp
              .fromMap,
        ),
      ),
      networkInterfaceCounts: pulumi.decodeInput(
        map['networkInterfaceCounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementNetworkInterfaceCount
              .fromMap,
        ),
      ),
      onDemandMaxPricePercentageOverLowestPrice: pulumi.decodeInput(
        map['onDemandMaxPricePercentageOverLowestPrice'],
        pulumi.decodeInt,
      ),
      requireHibernateSupport: pulumi.decodeInput(
        map['requireHibernateSupport'],
        pulumi.decodeBool,
      ),
      spotMaxPricePercentageOverLowestPrice: pulumi.decodeInput(
        map['spotMaxPricePercentageOverLowestPrice'],
        pulumi.decodeInt,
      ),
      totalLocalStorageGbs: pulumi.decodeInput(
        map['totalLocalStorageGbs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementTotalLocalStorageGb
              .fromMap,
        ),
      ),
      vcpuCounts: pulumi.decodeInput(
        map['vcpuCounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicyLaunchTemplateOverrideInstanceRequirementVcpuCount
              .fromMap,
        ),
      ),
    );
  }
}
