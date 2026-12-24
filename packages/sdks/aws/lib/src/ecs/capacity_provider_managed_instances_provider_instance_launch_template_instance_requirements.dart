// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_accelerator_count.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_accelerator_total_memory_mib.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_baseline_ebs_bandwidth_mbps.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_memory_gib_per_vcpu.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_memory_mib.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_network_bandwidth_gbps.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_network_interface_count.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_total_local_storage_gb.dart';
import 'capacity_provider_managed_instances_provider_instance_launch_template_instance_requirements_vcpu_count.dart';

class const CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirements({
  /// Minimum and maximum number of accelerators for the instance types. This is used when you need instances with specific numbers of GPUs or other accelerators. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsAcceleratorCount?
  >?
  acceleratorCount,

  /// Accelerator manufacturers to include. You can specify `nvidia`, `amd`, `amazon-web-services`, `xilinx`, or `habana` depending on your accelerator requirements. Valid values are `amazon-web-services`, `amd`, `nvidia`, `xilinx`, `habana`.
  final pulumi.Input<List<String>?>? acceleratorManufacturers,

  /// Specific accelerator names to include. For example, you can specify `a100`, `v100`, `k80`, or other specific accelerator models. Valid values are `a100`, `inferentia`, `k520`, `k80`, `m60`, `radeon-pro-v520`, `t4`, `vu9p`, `v100`, `a10g`, `h100`, `t4g`.
  final pulumi.Input<List<String>?>? acceleratorNames,

  /// Minimum and maximum total accelerator memory in mebibytes (MiB). This is important for GPU workloads that require specific amounts of video memory. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsAcceleratorTotalMemoryMib?
  >?
  acceleratorTotalMemoryMib,

  /// Accelerator types to include. You can specify `gpu` for GPUs, `fpga` for field programmable gate arrays, or `inference` for machine learning inference accelerators. Valid values are `gpu`, `fpga`, `inference`.
  final pulumi.Input<List<String>?>? acceleratorTypes,

  /// Instance types to include in the selection. When specified, Amazon ECS only considers these instance types, subject to the other requirements specified. Maximum of 400 instance types. You can specify instance type patterns using wildcards (e.g., `m5.*`).
  final pulumi.Input<List<String>?>? allowedInstanceTypes,

  /// Whether to include bare metal instance types. Set to `included` to allow bare metal instances, `excluded` to exclude them, or `required` to use only bare metal instances. Valid values are `included`, `excluded`, `required`.
  final pulumi.Input<String?>? bareMetal,

  /// Minimum and maximum baseline Amazon EBS bandwidth in megabits per second (Mbps). This is important for workloads with high storage I/O requirements. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsBaselineEbsBandwidthMbps?
  >?
  baselineEbsBandwidthMbps,

  /// Whether to include burstable performance instance types (T2, T3, T3a, T4g, T8i, T9g). Set to `included` to allow burstable instances, `excluded` to exclude them, or `required` to use only burstable instances. Valid values are `included`, `excluded`, `required`.
  final pulumi.Input<String?>? burstablePerformance,

  /// CPU manufacturers to include or exclude. You can specify `intel`, `amd`, or `amazon-web-services` to control which CPU types are used for your workloads. Valid values are `intel`, `amd`, `amazon-web-services`.
  final pulumi.Input<List<String>?>? cpuManufacturers,

  /// Instance types to exclude from selection. Use this to prevent Amazon ECS from selecting specific instance types that may not be suitable for your workloads. Maximum of 400 instance types.
  final pulumi.Input<List<String>?>? excludedInstanceTypes,

  /// Instance generations to include. You can specify `current` to use the latest generation instances, or `previous` to include previous generation instances for cost optimization. Valid values are `current`, `previous`.
  final pulumi.Input<List<String>?>? instanceGenerations,

  /// Whether to include instance types with local storage. Set to `included` to allow local storage, `excluded` to exclude it, or `required` to use only instances with local storage. Valid values are `included`, `excluded`, `required`.
  final pulumi.Input<String?>? localStorage,

  /// Local storage types to include. You can specify `hdd` for hard disk drives, `ssd` for solid state drives, or both. Valid values are `hdd`, `ssd`.
  final pulumi.Input<List<String>?>? localStorageTypes,

  /// Maximum price for Spot instances as a percentage of the optimal On-Demand price. This provides more precise cost control for Spot instance selection.
  final pulumi.Input<int?>? maxSpotPriceAsPercentageOfOptimalOnDemandPrice,

  /// Minimum and maximum amount of memory per vCPU in gibibytes (GiB). This helps ensure that instance types have the appropriate memory-to-CPU ratio for your workloads. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsMemoryGibPerVcpu?
  >?
  memoryGibPerVcpu,

  /// Minimum and maximum amount of memory in mebibytes (MiB) for the instance types. Amazon ECS selects instance types that have memory within this range. Detailed below.
  required final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsMemoryMib
  >
  memoryMib,

  /// Minimum and maximum network bandwidth in gigabits per second (Gbps). This is crucial for network-intensive workloads that require high throughput. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsNetworkBandwidthGbps?
  >?
  networkBandwidthGbps,

  /// Minimum and maximum number of network interfaces for the instance types. This is useful for workloads that require multiple network interfaces. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsNetworkInterfaceCount?
  >?
  networkInterfaceCount,

  /// Price protection threshold for On-Demand Instances, as a percentage higher than an identified On-Demand price. The identified On-Demand price is the price of the lowest priced current generation C, M, or R instance type with your specified attributes. When Amazon ECS selects instance types with your attributes, it will exclude instance types whose price exceeds your specified threshold.
  final pulumi.Input<int?>? onDemandMaxPricePercentageOverLowestPrice,

  /// Whether the instance types must support hibernation. When set to `true`, only instance types that support hibernation are selected.
  final pulumi.Input<bool?>? requireHibernateSupport,

  /// Maximum price for Spot instances as a percentage over the lowest priced On-Demand instance. This helps control Spot instance costs while maintaining access to capacity.
  final pulumi.Input<int?>? spotMaxPricePercentageOverLowestPrice,

  /// Minimum and maximum total local storage in gigabytes (GB) for instance types with local storage. Detailed below.
  final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsTotalLocalStorageGb?
  >?
  totalLocalStorageGb,

  /// Minimum and maximum number of vCPUs for the instance types. Amazon ECS selects instance types that have vCPU counts within this range. Detailed below.
  required final pulumi.Input<
    CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsVcpuCount
  >
  vcpuCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsAcceleratorCount,
            Map<String, dynamic>
          >(acceleratorCount, (value) => value.toMap()),
      'acceleratorManufacturers': ?acceleratorManufacturers,
      'acceleratorNames': ?acceleratorNames,
      'acceleratorTotalMemoryMib':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsAcceleratorTotalMemoryMib,
            Map<String, dynamic>
          >(acceleratorTotalMemoryMib, (value) => value.toMap()),
      'acceleratorTypes': ?acceleratorTypes,
      'allowedInstanceTypes': ?allowedInstanceTypes,
      'bareMetal': ?bareMetal,
      'baselineEbsBandwidthMbps':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsBaselineEbsBandwidthMbps,
            Map<String, dynamic>
          >(baselineEbsBandwidthMbps, (value) => value.toMap()),
      'burstablePerformance': ?burstablePerformance,
      'cpuManufacturers': ?cpuManufacturers,
      'excludedInstanceTypes': ?excludedInstanceTypes,
      'instanceGenerations': ?instanceGenerations,
      'localStorage': ?localStorage,
      'localStorageTypes': ?localStorageTypes,
      'maxSpotPriceAsPercentageOfOptimalOnDemandPrice':
          ?maxSpotPriceAsPercentageOfOptimalOnDemandPrice,
      'memoryGibPerVcpu':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsMemoryGibPerVcpu,
            Map<String, dynamic>
          >(memoryGibPerVcpu, (value) => value.toMap()),
      'memoryMib':
          pulumi.Input.mapInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsMemoryMib,
            Map<String, dynamic>
          >(memoryMib, (value) => value.toMap()),
      'networkBandwidthGbps':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsNetworkBandwidthGbps,
            Map<String, dynamic>
          >(networkBandwidthGbps, (value) => value.toMap()),
      'networkInterfaceCount':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsNetworkInterfaceCount,
            Map<String, dynamic>
          >(networkInterfaceCount, (value) => value.toMap()),
      'onDemandMaxPricePercentageOverLowestPrice':
          ?onDemandMaxPricePercentageOverLowestPrice,
      'requireHibernateSupport': ?requireHibernateSupport,
      'spotMaxPricePercentageOverLowestPrice':
          ?spotMaxPricePercentageOverLowestPrice,
      'totalLocalStorageGb':
          ?pulumi.Input.mapOptionalInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsTotalLocalStorageGb,
            Map<String, dynamic>
          >(totalLocalStorageGb, (value) => value.toMap()),
      'vcpuCount':
          pulumi.Input.mapInputValue<
            CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsVcpuCount,
            Map<String, dynamic>
          >(vcpuCount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalObjectInput(
        map['acceleratorCount'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsAcceleratorCount
            .fromMap,
      ),
      acceleratorManufacturers: pulumi.decodeOptionalInput(
        map['acceleratorManufacturers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      acceleratorNames: pulumi.decodeOptionalInput(
        map['acceleratorNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      acceleratorTotalMemoryMib: pulumi.decodeOptionalObjectInput(
        map['acceleratorTotalMemoryMib'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsAcceleratorTotalMemoryMib
            .fromMap,
      ),
      acceleratorTypes: pulumi.decodeOptionalInput(
        map['acceleratorTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedInstanceTypes: pulumi.decodeOptionalInput(
        map['allowedInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bareMetal: pulumi.decodeOptionalInput(
        map['bareMetal'],
        pulumi.decodeString,
      ),
      baselineEbsBandwidthMbps: pulumi.decodeOptionalObjectInput(
        map['baselineEbsBandwidthMbps'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsBaselineEbsBandwidthMbps
            .fromMap,
      ),
      burstablePerformance: pulumi.decodeOptionalInput(
        map['burstablePerformance'],
        pulumi.decodeString,
      ),
      cpuManufacturers: pulumi.decodeOptionalInput(
        map['cpuManufacturers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedInstanceTypes: pulumi.decodeOptionalInput(
        map['excludedInstanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceGenerations: pulumi.decodeOptionalInput(
        map['instanceGenerations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      localStorage: pulumi.decodeOptionalInput(
        map['localStorage'],
        pulumi.decodeString,
      ),
      localStorageTypes: pulumi.decodeOptionalInput(
        map['localStorageTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxSpotPriceAsPercentageOfOptimalOnDemandPrice: pulumi
          .decodeOptionalInput(
            map['maxSpotPriceAsPercentageOfOptimalOnDemandPrice'],
            pulumi.decodeInt,
          ),
      memoryGibPerVcpu: pulumi.decodeOptionalObjectInput(
        map['memoryGibPerVcpu'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsMemoryGibPerVcpu
            .fromMap,
      ),
      memoryMib: pulumi.decodeObjectInput(
        map['memoryMib'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsMemoryMib
            .fromMap,
      ),
      networkBandwidthGbps: pulumi.decodeOptionalObjectInput(
        map['networkBandwidthGbps'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsNetworkBandwidthGbps
            .fromMap,
      ),
      networkInterfaceCount: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceCount'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsNetworkInterfaceCount
            .fromMap,
      ),
      onDemandMaxPricePercentageOverLowestPrice: pulumi.decodeOptionalInput(
        map['onDemandMaxPricePercentageOverLowestPrice'],
        pulumi.decodeInt,
      ),
      requireHibernateSupport: pulumi.decodeOptionalInput(
        map['requireHibernateSupport'],
        pulumi.decodeBool,
      ),
      spotMaxPricePercentageOverLowestPrice: pulumi.decodeOptionalInput(
        map['spotMaxPricePercentageOverLowestPrice'],
        pulumi.decodeInt,
      ),
      totalLocalStorageGb: pulumi.decodeOptionalObjectInput(
        map['totalLocalStorageGb'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsTotalLocalStorageGb
            .fromMap,
      ),
      vcpuCount: pulumi.decodeObjectInput(
        map['vcpuCount'],
        CapacityProviderManagedInstancesProviderInstanceLaunchTemplateInstanceRequirementsVcpuCount
            .fromMap,
      ),
    );
  }
}
