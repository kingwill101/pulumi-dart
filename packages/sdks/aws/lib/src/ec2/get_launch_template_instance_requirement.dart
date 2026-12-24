// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_launch_template_instance_requirement_accelerator_count.dart';
import 'get_launch_template_instance_requirement_accelerator_total_memory_mib.dart';
import 'get_launch_template_instance_requirement_baseline_ebs_bandwidth_mbp.dart';
import 'get_launch_template_instance_requirement_memory_gib_per_vcpus.dart';
import 'get_launch_template_instance_requirement_memory_mib.dart';
import 'get_launch_template_instance_requirement_network_bandwidth_gbp.dart';
import 'get_launch_template_instance_requirement_network_interface_count.dart';
import 'get_launch_template_instance_requirement_total_local_storage_gb.dart';
import 'get_launch_template_instance_requirement_vcpu_count.dart';

class const GetLaunchTemplateInstanceRequirement({
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementAcceleratorCount>
  >
  acceleratorCounts,
  required final pulumi.Input<List<String>> acceleratorManufacturers,
  required final pulumi.Input<List<String>> acceleratorNames,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementAcceleratorTotalMemoryMib>
  >
  acceleratorTotalMemoryMibs,
  required final pulumi.Input<List<String>> acceleratorTypes,
  required final pulumi.Input<List<String>> allowedInstanceTypes,
  required final pulumi.Input<String> bareMetal,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementBaselineEbsBandwidthMbp>
  >
  baselineEbsBandwidthMbps,
  required final pulumi.Input<String> burstablePerformance,
  required final pulumi.Input<List<String>> cpuManufacturers,
  required final pulumi.Input<List<String>> excludedInstanceTypes,
  required final pulumi.Input<List<String>> instanceGenerations,
  required final pulumi.Input<String> localStorage,
  required final pulumi.Input<List<String>> localStorageTypes,
  required final pulumi.Input<int>
  maxSpotPriceAsPercentageOfOptimalOnDemandPrice,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementMemoryGibPerVcpus>
  >
  memoryGibPerVcpus,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementMemoryMib>
  >
  memoryMibs,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementNetworkBandwidthGbp>
  >
  networkBandwidthGbps,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementNetworkInterfaceCount>
  >
  networkInterfaceCounts,
  required final pulumi.Input<int> onDemandMaxPricePercentageOverLowestPrice,
  required final pulumi.Input<bool> requireHibernateSupport,
  required final pulumi.Input<int> spotMaxPricePercentageOverLowestPrice,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementTotalLocalStorageGb>
  >
  totalLocalStorageGbs,
  required final pulumi.Input<
    List<GetLaunchTemplateInstanceRequirementVcpuCount>
  >
  vcpuCounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCounts':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementAcceleratorCount>,
            List<Map<String, dynamic>>
          >(
            acceleratorCounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementAcceleratorCount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acceleratorManufacturers': acceleratorManufacturers,
      'acceleratorNames': acceleratorNames,
      'acceleratorTotalMemoryMibs':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementAcceleratorTotalMemoryMib>,
            List<Map<String, dynamic>>
          >(
            acceleratorTotalMemoryMibs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementAcceleratorTotalMemoryMib,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acceleratorTypes': acceleratorTypes,
      'allowedInstanceTypes': allowedInstanceTypes,
      'bareMetal': bareMetal,
      'baselineEbsBandwidthMbps':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementBaselineEbsBandwidthMbp>,
            List<Map<String, dynamic>>
          >(
            baselineEbsBandwidthMbps,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementBaselineEbsBandwidthMbp,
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
            List<GetLaunchTemplateInstanceRequirementMemoryGibPerVcpus>,
            List<Map<String, dynamic>>
          >(
            memoryGibPerVcpus,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementMemoryGibPerVcpus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memoryMibs':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementMemoryMib>,
            List<Map<String, dynamic>>
          >(
            memoryMibs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementMemoryMib,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkBandwidthGbps':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementNetworkBandwidthGbp>,
            List<Map<String, dynamic>>
          >(
            networkBandwidthGbps,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementNetworkBandwidthGbp,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInterfaceCounts':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementNetworkInterfaceCount>,
            List<Map<String, dynamic>>
          >(
            networkInterfaceCounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementNetworkInterfaceCount,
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
            List<GetLaunchTemplateInstanceRequirementTotalLocalStorageGb>,
            List<Map<String, dynamic>>
          >(
            totalLocalStorageGbs,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementTotalLocalStorageGb,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vcpuCounts':
          pulumi.Input.mapInputValue<
            List<GetLaunchTemplateInstanceRequirementVcpuCount>,
            List<Map<String, dynamic>>
          >(
            vcpuCounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetLaunchTemplateInstanceRequirementVcpuCount,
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
          GetLaunchTemplateInstanceRequirementAcceleratorCount.fromMap,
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
          GetLaunchTemplateInstanceRequirementAcceleratorTotalMemoryMib.fromMap,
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
          GetLaunchTemplateInstanceRequirementBaselineEbsBandwidthMbp.fromMap,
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
          GetLaunchTemplateInstanceRequirementMemoryGibPerVcpus.fromMap,
        ),
      ),
      memoryMibs: pulumi.decodeInput(
        map['memoryMibs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceRequirementMemoryMib.fromMap,
        ),
      ),
      networkBandwidthGbps: pulumi.decodeInput(
        map['networkBandwidthGbps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceRequirementNetworkBandwidthGbp.fromMap,
        ),
      ),
      networkInterfaceCounts: pulumi.decodeInput(
        map['networkInterfaceCounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceRequirementNetworkInterfaceCount.fromMap,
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
          GetLaunchTemplateInstanceRequirementTotalLocalStorageGb.fromMap,
        ),
      ),
      vcpuCounts: pulumi.decodeInput(
        map['vcpuCounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetLaunchTemplateInstanceRequirementVcpuCount.fromMap,
        ),
      ),
    );
  }
}
