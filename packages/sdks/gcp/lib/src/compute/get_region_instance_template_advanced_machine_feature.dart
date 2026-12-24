// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceTemplateAdvancedMachineFeature({
  /// Whether to enable nested virtualization or not.
  required final pulumi.Input<bool> enableNestedVirtualization,

  /// Whether to enable UEFI networking or not.
  required final pulumi.Input<bool> enableUefiNetworking,

  /// The PMU is a hardware component within the CPU core that monitors how the processor runs code. Valid values for the level of PMU are "STANDARD", "ENHANCED", and "ARCHITECTURAL".
  required final pulumi.Input<String> performanceMonitoringUnit,

  /// The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed.
  required final pulumi.Input<int> threadsPerCore,

  /// Turbo frequency mode to use for the instance. Currently supported modes is "ALL_CORE_MAX".
  required final pulumi.Input<String> turboMode,

  /// The number of physical cores to expose to an instance. Multiply by the number of threads per core to compute the total number of virtual CPUs to expose to the instance. If unset, the number of cores is inferred from the instance\'s nominal CPU count and the underlying platform\'s SMT width.
  required final pulumi.Input<int> visibleCoreCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNestedVirtualization': enableNestedVirtualization,
      'enableUefiNetworking': enableUefiNetworking,
      'performanceMonitoringUnit': performanceMonitoringUnit,
      'threadsPerCore': threadsPerCore,
      'turboMode': turboMode,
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
      performanceMonitoringUnit: pulumi.decodeInput(
        map['performanceMonitoringUnit'],
        pulumi.decodeString,
      ),
      threadsPerCore: pulumi.decodeInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
      turboMode: pulumi.decodeInput(map['turboMode'], pulumi.decodeString),
      visibleCoreCount: pulumi.decodeInput(
        map['visibleCoreCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
