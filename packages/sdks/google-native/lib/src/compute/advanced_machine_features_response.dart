// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies options for controlling advanced machine features. Options that would traditionally be configured in a BIOS belong here. Features that require operating system support may have corresponding entries in the GuestOsFeatures of an Image (e.g., whether or not the OS in the Image supports nested virtualization being enabled or disabled).
class const AdvancedMachineFeaturesResponse({
  /// Whether to enable nested virtualization or not (default is false).
  required final pulumi.Input<bool> enableNestedVirtualization,

  /// Whether to enable UEFI networking for instance creation.
  required final pulumi.Input<bool> enableUefiNetworking,

  /// The number of vNUMA nodes.
  required final pulumi.Input<int> numaNodeCount,

  /// Type of Performance Monitoring Unit requested on instance.
  required final pulumi.Input<String> performanceMonitoringUnit,

  /// The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed.
  required final pulumi.Input<int> threadsPerCore,

  /// The number of physical cores to expose to an instance. Multiply by the number of threads per core to compute the total number of virtual CPUs to expose to the instance. If unset, the number of cores is inferred from the instance's nominal CPU count and the underlying platform's SMT width.
  required final pulumi.Input<int> visibleCoreCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNestedVirtualization': enableNestedVirtualization,
      'enableUefiNetworking': enableUefiNetworking,
      'numaNodeCount': numaNodeCount,
      'performanceMonitoringUnit': performanceMonitoringUnit,
      'threadsPerCore': threadsPerCore,
      'visibleCoreCount': visibleCoreCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableNestedVirtualization: pulumi.decodeInput(
        map['enableNestedVirtualization'],
        pulumi.decodeBool,
      ),
      enableUefiNetworking: pulumi.decodeInput(
        map['enableUefiNetworking'],
        pulumi.decodeBool,
      ),
      numaNodeCount: pulumi.decodeInput(map['numaNodeCount'], pulumi.decodeInt),
      performanceMonitoringUnit: pulumi.decodeInput(
        map['performanceMonitoringUnit'],
        pulumi.decodeString,
      ),
      threadsPerCore: pulumi.decodeInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
      visibleCoreCount: pulumi.decodeInput(
        map['visibleCoreCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
