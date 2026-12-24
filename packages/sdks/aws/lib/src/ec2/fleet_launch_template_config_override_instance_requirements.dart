// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_launch_template_config_override_instance_requirements_accelerator_count.dart';
import 'fleet_launch_template_config_override_instance_requirements_accelerator_total_memory_mib.dart';
import 'fleet_launch_template_config_override_instance_requirements_baseline_ebs_bandwidth_mbps.dart';
import 'fleet_launch_template_config_override_instance_requirements_memory_gib_per_vcpu.dart';
import 'fleet_launch_template_config_override_instance_requirements_memory_mib.dart';
import 'fleet_launch_template_config_override_instance_requirements_network_bandwidth_gbps.dart';
import 'fleet_launch_template_config_override_instance_requirements_network_interface_count.dart';
import 'fleet_launch_template_config_override_instance_requirements_total_local_storage_gb.dart';
import 'fleet_launch_template_config_override_instance_requirements_vcpu_count.dart';

class const FleetLaunchTemplateConfigOverrideInstanceRequirements({
  /// Block describing the minimum and maximum number of accelerators (GPUs, FPGAs, or AWS Inferentia chips). Default is no minimum or maximum limits.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorCount?
  >?
  acceleratorCount,

  /// List of accelerator manufacturer names. Default is any manufacturer.
  final pulumi.Input<List<String>?>? acceleratorManufacturers,

  /// List of accelerator names. Default is any accelerator.
  final pulumi.Input<List<String>?>? acceleratorNames,

  /// Block describing the minimum and maximum total memory of the accelerators. Default is no minimum or maximum.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorTotalMemoryMib?
  >?
  acceleratorTotalMemoryMib,

  /// The accelerator types that must be on the instance type. Default is any accelerator type.
  final pulumi.Input<List<String>?>? acceleratorTypes,

  /// The instance types to apply your specified attributes against. All other instance types are ignored, even if they match your specified attributes. You can use strings with one or more wild cards,represented by an asterisk (\*). The following are examples: `c5*`, `m5a.*`, `r*`, `*3*`. For example, if you specify `c5*`, you are excluding the entire C5 instance family, which includes all C5a and C5n instance types. If you specify `m5a.*`, you are excluding all the M5a instance types, but not the M5n instance types. Maximum of 400 entries in the list; each entry is limited to 30 characters. Default is no excluded instance types. Default is any instance type.
  ///
  /// If you specify `AllowedInstanceTypes`, you can't specify `ExcludedInstanceTypes`.
  final pulumi.Input<List<String>?>? allowedInstanceTypes,

  /// Indicate whether bare metal instance types should be `included`, `excluded`, or `required`. Default is `excluded`.
  final pulumi.Input<String?>? bareMetal,

  /// Block describing the minimum and maximum baseline EBS bandwidth, in Mbps. Default is no minimum or maximum.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsBaselineEbsBandwidthMbps?
  >?
  baselineEbsBandwidthMbps,

  /// Indicates whether burstable performance T instance types are `included`, `excluded`, or `required`. Default is `excluded`.
  final pulumi.Input<String?>? burstablePerformance,

  /// The CPU manufacturers to include. Default is any manufacturer.
  /// &gt; **NOTE:** Don't confuse the CPU hardware manufacturer with the CPU hardware architecture. Instances will be launched with a compatible CPU architecture based on the AMI that you specify in your launch template.
  final pulumi.Input<List<String>?>? cpuManufacturers,

  /// The instance types to exclude. You can use strings with one or more wild cards, represented by an asterisk (\*). The following are examples: `c5*`, `m5a.*`, `r*`, `*3*`. For example, if you specify `c5*`, you are excluding the entire C5 instance family, which includes all C5a and C5n instance types. If you specify `m5a.*`, you are excluding all the M5a instance types, but not the M5n instance types. Maximum of 400 entries in the list; each entry is limited to 30 characters. Default is no excluded instance types.
  ///
  /// If you specify `AllowedInstanceTypes`, you can't specify `ExcludedInstanceTypes`.
  final pulumi.Input<List<String>?>? excludedInstanceTypes,

  /// Indicates whether current or previous generation instance types are included. The current generation instance types are recommended for use. Valid values are `current` and `previous`. Default is `current` and `previous` generation instance types.
  final pulumi.Input<List<String>?>? instanceGenerations,

  /// Indicate whether instance types with local storage volumes are `included`, `excluded`, or `required`. Default is `included`.
  final pulumi.Input<String?>? localStorage,

  /// List of local storage type names. Valid values are `hdd` and `ssd`. Default any storage type.
  final pulumi.Input<List<String>?>? localStorageTypes,

  /// The price protection threshold for Spot Instances. This is the maximum you’ll pay for a Spot Instance, expressed as a percentage higher than the cheapest M, C, or R instance type with your specified attributes. When Amazon EC2 Auto Scaling selects instance types with your attributes, we will exclude instance types whose price is higher than your threshold. The parameter accepts an integer, which Amazon EC2 Auto Scaling interprets as a percentage. To turn off price protection, specify a high value, such as 999999. Conflicts with `spotMaxPricePercentageOverLowestPrice`
  final pulumi.Input<int?>? maxSpotPriceAsPercentageOfOptimalOnDemandPrice,

  /// Block describing the minimum and maximum amount of memory (GiB) per vCPU. Default is no minimum or maximum.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsMemoryGibPerVcpu?
  >?
  memoryGibPerVcpu,

  /// The minimum and maximum amount of memory per vCPU, in GiB. Default is no minimum or maximum limits.
  required final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsMemoryMib
  >
  memoryMib,

  /// The minimum and maximum amount of network bandwidth, in gigabits per second (Gbps). Default is No minimum or maximum.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkBandwidthGbps?
  >?
  networkBandwidthGbps,

  /// Block describing the minimum and maximum number of network interfaces. Default is no minimum or maximum.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkInterfaceCount?
  >?
  networkInterfaceCount,

  /// The price protection threshold for On-Demand Instances. This is the maximum you’ll pay for an On-Demand Instance, expressed as a percentage higher than the cheapest M, C, or R instance type with your specified attributes. When Amazon EC2 Auto Scaling selects instance types with your attributes, we will exclude instance types whose price is higher than your threshold. The parameter accepts an integer, which Amazon EC2 Auto Scaling interprets as a percentage. To turn off price protection, specify a high value, such as 999999. Default is 20.
  ///
  /// If you set `targetCapacityUnitType` to `vcpu` or `memory-mib`, the price protection threshold is applied based on the per-vCPU or per-memory price instead of the per-instance price.
  final pulumi.Input<int?>? onDemandMaxPricePercentageOverLowestPrice,

  /// Indicate whether instance types must support On-Demand Instance Hibernation, either `true` or `false`. Default is `false`.
  final pulumi.Input<bool?>? requireHibernateSupport,

  /// The price protection threshold for Spot Instances. This is the maximum you’ll pay for a Spot Instance, expressed as a percentage higher than the cheapest M, C, or R instance type with your specified attributes. When Amazon EC2 Auto Scaling selects instance types with your attributes, we will exclude instance types whose price is higher than your threshold. The parameter accepts an integer, which Amazon EC2 Auto Scaling interprets as a percentage. To turn off price protection, specify a high value, such as 999999. Default is 100. Conflicts with `maxSpotPriceAsPercentageOfOptimalOnDemandPrice`
  ///
  /// If you set DesiredCapacityType to vcpu or memory-mib, the price protection threshold is applied based on the per vCPU or per memory price instead of the per instance price.
  final pulumi.Input<int?>? spotMaxPricePercentageOverLowestPrice,

  /// Block describing the minimum and maximum total local storage (GB). Default is no minimum or maximum.
  final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsTotalLocalStorageGb?
  >?
  totalLocalStorageGb,

  /// Block describing the minimum and maximum number of vCPUs. Default is no maximum.
  required final pulumi.Input<
    FleetLaunchTemplateConfigOverrideInstanceRequirementsVcpuCount
  >
  vcpuCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorCount':
          ?pulumi.Input.mapOptionalInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorCount,
            Map<String, dynamic>
          >(acceleratorCount, (value) => value.toMap()),
      'acceleratorManufacturers': ?acceleratorManufacturers,
      'acceleratorNames': ?acceleratorNames,
      'acceleratorTotalMemoryMib':
          ?pulumi.Input.mapOptionalInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorTotalMemoryMib,
            Map<String, dynamic>
          >(acceleratorTotalMemoryMib, (value) => value.toMap()),
      'acceleratorTypes': ?acceleratorTypes,
      'allowedInstanceTypes': ?allowedInstanceTypes,
      'bareMetal': ?bareMetal,
      'baselineEbsBandwidthMbps':
          ?pulumi.Input.mapOptionalInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsBaselineEbsBandwidthMbps,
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
            FleetLaunchTemplateConfigOverrideInstanceRequirementsMemoryGibPerVcpu,
            Map<String, dynamic>
          >(memoryGibPerVcpu, (value) => value.toMap()),
      'memoryMib':
          pulumi.Input.mapInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsMemoryMib,
            Map<String, dynamic>
          >(memoryMib, (value) => value.toMap()),
      'networkBandwidthGbps':
          ?pulumi.Input.mapOptionalInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkBandwidthGbps,
            Map<String, dynamic>
          >(networkBandwidthGbps, (value) => value.toMap()),
      'networkInterfaceCount':
          ?pulumi.Input.mapOptionalInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkInterfaceCount,
            Map<String, dynamic>
          >(networkInterfaceCount, (value) => value.toMap()),
      'onDemandMaxPricePercentageOverLowestPrice':
          ?onDemandMaxPricePercentageOverLowestPrice,
      'requireHibernateSupport': ?requireHibernateSupport,
      'spotMaxPricePercentageOverLowestPrice':
          ?spotMaxPricePercentageOverLowestPrice,
      'totalLocalStorageGb':
          ?pulumi.Input.mapOptionalInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsTotalLocalStorageGb,
            Map<String, dynamic>
          >(totalLocalStorageGb, (value) => value.toMap()),
      'vcpuCount':
          pulumi.Input.mapInputValue<
            FleetLaunchTemplateConfigOverrideInstanceRequirementsVcpuCount,
            Map<String, dynamic>
          >(vcpuCount, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorCount: pulumi.decodeOptionalObjectInput(
        map['acceleratorCount'],
        FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorCount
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
        FleetLaunchTemplateConfigOverrideInstanceRequirementsAcceleratorTotalMemoryMib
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
        FleetLaunchTemplateConfigOverrideInstanceRequirementsBaselineEbsBandwidthMbps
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
        FleetLaunchTemplateConfigOverrideInstanceRequirementsMemoryGibPerVcpu
            .fromMap,
      ),
      memoryMib: pulumi.decodeObjectInput(
        map['memoryMib'],
        FleetLaunchTemplateConfigOverrideInstanceRequirementsMemoryMib.fromMap,
      ),
      networkBandwidthGbps: pulumi.decodeOptionalObjectInput(
        map['networkBandwidthGbps'],
        FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkBandwidthGbps
            .fromMap,
      ),
      networkInterfaceCount: pulumi.decodeOptionalObjectInput(
        map['networkInterfaceCount'],
        FleetLaunchTemplateConfigOverrideInstanceRequirementsNetworkInterfaceCount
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
        FleetLaunchTemplateConfigOverrideInstanceRequirementsTotalLocalStorageGb
            .fromMap,
      ),
      vcpuCount: pulumi.decodeObjectInput(
        map['vcpuCount'],
        FleetLaunchTemplateConfigOverrideInstanceRequirementsVcpuCount.fromMap,
      ),
    );
  }
}
