// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_type_fpga.dart';
import 'get_instance_type_gpus.dart';
import 'get_instance_type_inference_accelerator.dart';
import 'get_instance_type_instance_disk.dart';
import 'get_instance_type_media_accelerator.dart';
import 'get_instance_type_network_card.dart';
import 'get_instance_type_neuron_device.dart';

/// Result data returned by getInstanceType.
class const GetInstanceTypeResult({
  /// `true` if auto recovery is supported.
  final bool? autoRecoverySupported,

  /// A set of strings of valid settings for [configurable bandwidth weighting](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configure-bandwidth-weighting.html), if supported.
  final List<String>? bandwidthWeightings,

  /// `true` if it is a bare metal instance type.
  final bool? bareMetal,

  /// A set of strings of supported boot modes.
  final List<String>? bootModes,

  /// `true` if the instance type is a burstable performance instance type.
  final bool? burstablePerformanceSupported,

  /// `true`  if the instance type is a current generation.
  final bool? currentGeneration,

  /// `true` if Dedicated Hosts are supported on the instance type.
  final bool? dedicatedHostsSupported,

  /// Default number of cores for the instance type.
  final int? defaultCores,

  /// The index of the default network card, starting at `0`.
  final int? defaultNetworkCardIndex,

  /// The  default  number of threads per core for the instance type.
  final int? defaultThreadsPerCore,

  /// Default number of vCPUs for the instance type.
  final int? defaultVcpus,

  /// Indicates whether Amazon EBS encryption is supported.
  final String? ebsEncryptionSupport,

  /// Whether non-volatile memory express (NVMe) is supported.
  final String? ebsNvmeSupport,

  /// Indicates that the instance type is Amazon EBS-optimized.
  final String? ebsOptimizedSupport,

  /// The baseline bandwidth performance for an EBS-optimized instance type, in Mbps.
  final int? ebsPerformanceBaselineBandwidth,

  /// The baseline input/output storage operations per seconds for an EBS-optimized instance type.
  final int? ebsPerformanceBaselineIops,

  /// The baseline throughput performance for an EBS-optimized instance type, in MBps.
  final double? ebsPerformanceBaselineThroughput,

  /// The maximum bandwidth performance for an EBS-optimized instance type, in Mbps.
  final int? ebsPerformanceMaximumBandwidth,

  /// The maximum input/output storage operations per second for an EBS-optimized instance type.
  final int? ebsPerformanceMaximumIops,

  /// The maximum throughput performance for an EBS-optimized instance type, in MBps.
  final double? ebsPerformanceMaximumThroughput,

  /// The maximum number of Elastic Fabric Adapters for the instance type.
  final int? efaMaximumInterfaces,

  /// `true` if Elastic Fabric Adapter (EFA) is supported.
  final bool? efaSupported,

  /// `true` if the instance type supports [ENA Express](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ena-express.html).
  final bool? enaSrdSupported,

  /// Indicates whether Elastic Network Adapter (ENA) is `"supported"`, `"required"`, or `"unsupported"`.
  final String? enaSupport,

  /// `true` if encryption in-transit between instances is supported.
  final bool? encryptionInTransitSupported,

  /// Describes the FPGA accelerator settings for the instance type.
  /// * `fpgas.#.count` - The count of FPGA accelerators for the instance type.
  /// * `fpgas.#.manufacturer` - The manufacturer of the FPGA accelerator.
  /// * `fpgas.#.memory_size` - The size (in MiB) of the memory available to the FPGA accelerator.
  /// * `fpgas.#.name` - The name of the FPGA accelerator.
  final List<GetInstanceTypeFpga>? fpgas,

  /// `true` if the instance type is eligible for the free tier.
  final bool? freeTierEligible,

  /// Describes the GPU accelerators for the instance type.
  /// * `gpus.#.count` - The number of GPUs for the instance type.
  /// * `gpus.#.manufacturer` - The manufacturer of the GPU accelerator.
  /// * `gpus.#.memory_size` - The size (in MiB) of the memory available to the GPU accelerator.
  /// * `gpus.#.name` - The name of the GPU accelerator.
  final List<GetInstanceTypeGpus>? gpuses,

  /// `true` if On-Demand hibernation is supported.
  final bool? hibernationSupported,

  /// Hypervisor used for the instance type.
  final String? hypervisor,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Describes the Inference accelerators for the instance type.
  /// * `inference_accelerators.#.count` - The number of Inference accelerators for the instance type.
  /// * `inference_accelerators.#.manufacturer` - The manufacturer of the Inference accelerator.
  /// * `inference_accelerators.#.memory_size` - The size (in MiB) of the memory available to the inference accelerator.
  /// * `inference_accelerators.#.name` - The name of the Inference accelerator.
  final List<GetInstanceTypeInferenceAccelerator>? inferenceAccelerators,

  /// Describes the disks for the instance type.
  /// * `instance_disks.#.count` - The number of disks with this configuration.
  /// * `instance_disks.#.size` - The size of the disk in GB.
  /// * `instance_disks.#.type` - The type of disk.
  final List<GetInstanceTypeInstanceDisk>? instanceDisks,

  /// `true` if instance storage is supported.
  final bool? instanceStorageSupported,
  final String? instanceType,

  /// `true` if IPv6 is supported.
  final bool? ipv6Supported,

  /// The maximum number of IPv4 addresses per network interface.
  final int? maximumIpv4AddressesPerInterface,

  /// The maximum number of IPv6 addresses per network interface.
  final int? maximumIpv6AddressesPerInterface,

  /// The maximum number of physical network cards that can be allocated to the instance.
  final int? maximumNetworkCards,

  /// The maximum number of network interfaces for the instance type.
  final int? maximumNetworkInterfaces,

  /// Describes the media accelerator settings for the instance type.
  /// * `media_accelerators.#.count` - The number of media accelerators for the instance type.
  /// * `media_accelerators.#.manufacturer` - The manufacturer of the media accelerator.
  /// * `media_accelerators.#.memory_size` - The size (in MiB) of the memory available to each media accelerator.
  /// * `media_accelerators.#.name` - The name of the media accelerator.
  final List<GetInstanceTypeMediaAccelerator>? mediaAccelerators,

  /// Size of the instance memory, in MiB.
  final int? memorySize,

  /// Describes the network cards for the instance type.
  /// * `network_cards.#.baseline_bandwidth` - The baseline network performance (in Gbps) of the network card.
  /// * `network_cards.#.index` - The index of the network card.
  /// * `network_cards.#.maximum_interfaces` - The maximum number of network interfaces for the /network card.
  /// * `network_cards.#.performance` - Describes the network performance of the network card.
  /// * `network_cards.#.peak_bandwidth` - The peak (burst) network performance (in Gbps) of the network card.
  final List<GetInstanceTypeNetworkCard>? networkCards,

  /// Describes the network performance.
  final String? networkPerformance,

  /// Describes the Neuron accelerator settings for the instance type.
  /// * `neuron_devices.#.core_count` - The number of cores available to the neuron accelerator.
  /// * `neuron_devices.#.core_version` - A number representing the version of the neuron accelerator.
  /// * `neuron_devices.#.count` - The number of neuron accelerators for the instance type.
  /// * `neuron_devices.#.memory_size` - The size (in MiB) of the memory available to the neuron accelerator.
  /// * `neuron_devices.#.name` - The name of the neuron accelerator.
  final List<GetInstanceTypeNeuronDevice>? neuronDevices,

  /// Indicates whether Nitro Enclaves is `"supported"` or `"unsupported"`.
  final String? nitroEnclavesSupport,

  /// Indicates whether NitroTPM is `"supported"` or `"unsupported"`.
  final String? nitroTpmSupport,

  /// A set of strings indicating the supported NitroTPM versions.
  final List<String>? nitroTpmSupportedVersions,

  /// `true` if a local Precision Time Protocol (PTP) hardware clock (PHC) is supported.
  final String? phcSupport,
  final String? region,

  /// A list of strings of architectures supported by the instance type.
  final List<String>? supportedArchitectures,

  /// A set of strings indicating supported CPU features.
  final List<String>? supportedCpuFeatures,

  /// A list of supported placement groups types.
  final List<String>? supportedPlacementStrategies,

  /// A list of supported root device types.
  final List<String>? supportedRootDeviceTypes,

  /// A list of supported usage classes.  Usage classes are `"spot"`, `"on-demand"`, or `"capacity-block"`.
  final List<String>? supportedUsagesClasses,

  /// The supported virtualization types.
  final List<String>? supportedVirtualizationTypes,

  /// The speed of the processor, in GHz.
  final double? sustainedClockSpeed,

  /// Total memory of all FPGA accelerators for the instance type (in MiB).
  final int? totalFpgaMemory,

  /// Total size of the memory for the GPU accelerators for the instance type (in MiB).
  final int? totalGpuMemory,

  /// The total size of the memory for the neuron accelerators for the instance type (in MiB).
  final int? totalInferenceMemory,

  /// The total size of the instance disks, in GB.
  final int? totalInstanceStorage,

  /// The total size of the memory for the media accelerators for the instance type (in MiB).
  final int? totalMediaMemory,

  /// The total size of the memory for the neuron accelerators for the instance type (in MiB).
  final int? totalNeuronDeviceMemory,

  /// List of the valid number of cores that can be configured for the instance type.
  final List<int>? validCores,

  /// List of the valid number of threads per core that can be configured for the instance type.
  final List<int>? validThreadsPerCores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRecoverySupported': ?autoRecoverySupported,
      'bandwidthWeightings': ?bandwidthWeightings,
      'bareMetal': ?bareMetal,
      'bootModes': ?bootModes,
      'burstablePerformanceSupported': ?burstablePerformanceSupported,
      'currentGeneration': ?currentGeneration,
      'dedicatedHostsSupported': ?dedicatedHostsSupported,
      'defaultCores': ?defaultCores,
      'defaultNetworkCardIndex': ?defaultNetworkCardIndex,
      'defaultThreadsPerCore': ?defaultThreadsPerCore,
      'defaultVcpus': ?defaultVcpus,
      'ebsEncryptionSupport': ?ebsEncryptionSupport,
      'ebsNvmeSupport': ?ebsNvmeSupport,
      'ebsOptimizedSupport': ?ebsOptimizedSupport,
      'ebsPerformanceBaselineBandwidth': ?ebsPerformanceBaselineBandwidth,
      'ebsPerformanceBaselineIops': ?ebsPerformanceBaselineIops,
      'ebsPerformanceBaselineThroughput': ?ebsPerformanceBaselineThroughput,
      'ebsPerformanceMaximumBandwidth': ?ebsPerformanceMaximumBandwidth,
      'ebsPerformanceMaximumIops': ?ebsPerformanceMaximumIops,
      'ebsPerformanceMaximumThroughput': ?ebsPerformanceMaximumThroughput,
      'efaMaximumInterfaces': ?efaMaximumInterfaces,
      'efaSupported': ?efaSupported,
      'enaSrdSupported': ?enaSrdSupported,
      'enaSupport': ?enaSupport,
      'encryptionInTransitSupported': ?encryptionInTransitSupported,
      'fpgas': ?switch (fpgas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceTypeFpga, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'freeTierEligible': ?freeTierEligible,
      'gpuses': ?switch (gpuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetInstanceTypeGpus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hibernationSupported': ?hibernationSupported,
      'hypervisor': ?hypervisor,
      'id': ?id,
      'inferenceAccelerators': ?switch (inferenceAccelerators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeInferenceAccelerator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceDisks': ?switch (instanceDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeInstanceDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'instanceStorageSupported': ?instanceStorageSupported,
      'instanceType': ?instanceType,
      'ipv6Supported': ?ipv6Supported,
      'maximumIpv4AddressesPerInterface': ?maximumIpv4AddressesPerInterface,
      'maximumIpv6AddressesPerInterface': ?maximumIpv6AddressesPerInterface,
      'maximumNetworkCards': ?maximumNetworkCards,
      'maximumNetworkInterfaces': ?maximumNetworkInterfaces,
      'mediaAccelerators': ?switch (mediaAccelerators) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeMediaAccelerator,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memorySize': ?memorySize,
      'networkCards': ?switch (networkCards) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeNetworkCard,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'networkPerformance': ?networkPerformance,
      'neuronDevices': ?switch (neuronDevices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeNeuronDevice,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nitroEnclavesSupport': ?nitroEnclavesSupport,
      'nitroTpmSupport': ?nitroTpmSupport,
      'nitroTpmSupportedVersions': ?nitroTpmSupportedVersions,
      'phcSupport': ?phcSupport,
      'region': ?region,
      'supportedArchitectures': ?supportedArchitectures,
      'supportedCpuFeatures': ?supportedCpuFeatures,
      'supportedPlacementStrategies': ?supportedPlacementStrategies,
      'supportedRootDeviceTypes': ?supportedRootDeviceTypes,
      'supportedUsagesClasses': ?supportedUsagesClasses,
      'supportedVirtualizationTypes': ?supportedVirtualizationTypes,
      'sustainedClockSpeed': ?sustainedClockSpeed,
      'totalFpgaMemory': ?totalFpgaMemory,
      'totalGpuMemory': ?totalGpuMemory,
      'totalInferenceMemory': ?totalInferenceMemory,
      'totalInstanceStorage': ?totalInstanceStorage,
      'totalMediaMemory': ?totalMediaMemory,
      'totalNeuronDeviceMemory': ?totalNeuronDeviceMemory,
      'validCores': ?validCores,
      'validThreadsPerCores': ?validThreadsPerCores,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRecoverySupported: pulumi.decodeOptional(
        map['autoRecoverySupported'],
        pulumi.decodeBool,
      ),
      bandwidthWeightings: pulumi.decodeOptional(
        map['bandwidthWeightings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bareMetal: pulumi.decodeOptional(map['bareMetal'], pulumi.decodeBool),
      bootModes: pulumi.decodeOptional(
        map['bootModes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      burstablePerformanceSupported: pulumi.decodeOptional(
        map['burstablePerformanceSupported'],
        pulumi.decodeBool,
      ),
      currentGeneration: pulumi.decodeOptional(
        map['currentGeneration'],
        pulumi.decodeBool,
      ),
      dedicatedHostsSupported: pulumi.decodeOptional(
        map['dedicatedHostsSupported'],
        pulumi.decodeBool,
      ),
      defaultCores: pulumi.decodeOptional(
        map['defaultCores'],
        pulumi.decodeInt,
      ),
      defaultNetworkCardIndex: pulumi.decodeOptional(
        map['defaultNetworkCardIndex'],
        pulumi.decodeInt,
      ),
      defaultThreadsPerCore: pulumi.decodeOptional(
        map['defaultThreadsPerCore'],
        pulumi.decodeInt,
      ),
      defaultVcpus: pulumi.decodeOptional(
        map['defaultVcpus'],
        pulumi.decodeInt,
      ),
      ebsEncryptionSupport: pulumi.decodeOptional(
        map['ebsEncryptionSupport'],
        pulumi.decodeString,
      ),
      ebsNvmeSupport: pulumi.decodeOptional(
        map['ebsNvmeSupport'],
        pulumi.decodeString,
      ),
      ebsOptimizedSupport: pulumi.decodeOptional(
        map['ebsOptimizedSupport'],
        pulumi.decodeString,
      ),
      ebsPerformanceBaselineBandwidth: pulumi.decodeOptional(
        map['ebsPerformanceBaselineBandwidth'],
        pulumi.decodeInt,
      ),
      ebsPerformanceBaselineIops: pulumi.decodeOptional(
        map['ebsPerformanceBaselineIops'],
        pulumi.decodeInt,
      ),
      ebsPerformanceBaselineThroughput: pulumi.decodeOptional(
        map['ebsPerformanceBaselineThroughput'],
        pulumi.decodeNumber,
      ),
      ebsPerformanceMaximumBandwidth: pulumi.decodeOptional(
        map['ebsPerformanceMaximumBandwidth'],
        pulumi.decodeInt,
      ),
      ebsPerformanceMaximumIops: pulumi.decodeOptional(
        map['ebsPerformanceMaximumIops'],
        pulumi.decodeInt,
      ),
      ebsPerformanceMaximumThroughput: pulumi.decodeOptional(
        map['ebsPerformanceMaximumThroughput'],
        pulumi.decodeNumber,
      ),
      efaMaximumInterfaces: pulumi.decodeOptional(
        map['efaMaximumInterfaces'],
        pulumi.decodeInt,
      ),
      efaSupported: pulumi.decodeOptional(
        map['efaSupported'],
        pulumi.decodeBool,
      ),
      enaSrdSupported: pulumi.decodeOptional(
        map['enaSrdSupported'],
        pulumi.decodeBool,
      ),
      enaSupport: pulumi.decodeOptional(map['enaSupport'], pulumi.decodeString),
      encryptionInTransitSupported: pulumi.decodeOptional(
        map['encryptionInTransitSupported'],
        pulumi.decodeBool,
      ),
      fpgas: pulumi.decodeOptional(
        map['fpgas'],
        (value) => pulumi.decodeObjectList(value, GetInstanceTypeFpga.fromMap),
      ),
      freeTierEligible: pulumi.decodeOptional(
        map['freeTierEligible'],
        pulumi.decodeBool,
      ),
      gpuses: pulumi.decodeOptional(
        map['gpuses'],
        (value) => pulumi.decodeObjectList(value, GetInstanceTypeGpus.fromMap),
      ),
      hibernationSupported: pulumi.decodeOptional(
        map['hibernationSupported'],
        pulumi.decodeBool,
      ),
      hypervisor: pulumi.decodeOptional(map['hypervisor'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inferenceAccelerators: pulumi.decodeOptional(
        map['inferenceAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTypeInferenceAccelerator.fromMap,
        ),
      ),
      instanceDisks: pulumi.decodeOptional(
        map['instanceDisks'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceTypeInstanceDisk.fromMap),
      ),
      instanceStorageSupported: pulumi.decodeOptional(
        map['instanceStorageSupported'],
        pulumi.decodeBool,
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      ipv6Supported: pulumi.decodeOptional(
        map['ipv6Supported'],
        pulumi.decodeBool,
      ),
      maximumIpv4AddressesPerInterface: pulumi.decodeOptional(
        map['maximumIpv4AddressesPerInterface'],
        pulumi.decodeInt,
      ),
      maximumIpv6AddressesPerInterface: pulumi.decodeOptional(
        map['maximumIpv6AddressesPerInterface'],
        pulumi.decodeInt,
      ),
      maximumNetworkCards: pulumi.decodeOptional(
        map['maximumNetworkCards'],
        pulumi.decodeInt,
      ),
      maximumNetworkInterfaces: pulumi.decodeOptional(
        map['maximumNetworkInterfaces'],
        pulumi.decodeInt,
      ),
      mediaAccelerators: pulumi.decodeOptional(
        map['mediaAccelerators'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTypeMediaAccelerator.fromMap,
        ),
      ),
      memorySize: pulumi.decodeOptional(map['memorySize'], pulumi.decodeInt),
      networkCards: pulumi.decodeOptional(
        map['networkCards'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceTypeNetworkCard.fromMap),
      ),
      networkPerformance: pulumi.decodeOptional(
        map['networkPerformance'],
        pulumi.decodeString,
      ),
      neuronDevices: pulumi.decodeOptional(
        map['neuronDevices'],
        (value) =>
            pulumi.decodeObjectList(value, GetInstanceTypeNeuronDevice.fromMap),
      ),
      nitroEnclavesSupport: pulumi.decodeOptional(
        map['nitroEnclavesSupport'],
        pulumi.decodeString,
      ),
      nitroTpmSupport: pulumi.decodeOptional(
        map['nitroTpmSupport'],
        pulumi.decodeString,
      ),
      nitroTpmSupportedVersions: pulumi.decodeOptional(
        map['nitroTpmSupportedVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      phcSupport: pulumi.decodeOptional(map['phcSupport'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      supportedArchitectures: pulumi.decodeOptional(
        map['supportedArchitectures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedCpuFeatures: pulumi.decodeOptional(
        map['supportedCpuFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedPlacementStrategies: pulumi.decodeOptional(
        map['supportedPlacementStrategies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedRootDeviceTypes: pulumi.decodeOptional(
        map['supportedRootDeviceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedUsagesClasses: pulumi.decodeOptional(
        map['supportedUsagesClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedVirtualizationTypes: pulumi.decodeOptional(
        map['supportedVirtualizationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sustainedClockSpeed: pulumi.decodeOptional(
        map['sustainedClockSpeed'],
        pulumi.decodeNumber,
      ),
      totalFpgaMemory: pulumi.decodeOptional(
        map['totalFpgaMemory'],
        pulumi.decodeInt,
      ),
      totalGpuMemory: pulumi.decodeOptional(
        map['totalGpuMemory'],
        pulumi.decodeInt,
      ),
      totalInferenceMemory: pulumi.decodeOptional(
        map['totalInferenceMemory'],
        pulumi.decodeInt,
      ),
      totalInstanceStorage: pulumi.decodeOptional(
        map['totalInstanceStorage'],
        pulumi.decodeInt,
      ),
      totalMediaMemory: pulumi.decodeOptional(
        map['totalMediaMemory'],
        pulumi.decodeInt,
      ),
      totalNeuronDeviceMemory: pulumi.decodeOptional(
        map['totalNeuronDeviceMemory'],
        pulumi.decodeInt,
      ),
      validCores: pulumi.decodeOptional(
        map['validCores'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      validThreadsPerCores: pulumi.decodeOptional(
        map['validThreadsPerCores'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
