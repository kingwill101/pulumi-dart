// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceFromMachineImageAdvancedMachineFeatures({
  /// Whether to enable nested virtualization or not.
  final pulumi.Input<bool?>? enableNestedVirtualization,

  /// Whether to enable UEFI networking for the instance.
  final pulumi.Input<bool?>? enableUefiNetworking,

  /// The PMU is a hardware component within the CPU core that monitors how the processor runs code. Valid values for the level of PMU are "STANDARD", "ENHANCED", and "ARCHITECTURAL".
  final pulumi.Input<String?>? performanceMonitoringUnit,

  /// The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed.
  final pulumi.Input<int?>? threadsPerCore,

  /// Turbo frequency mode to use for the instance. Currently supported modes is "ALL_CORE_MAX".
  final pulumi.Input<String?>? turboMode,

  /// The number of physical cores to expose to an instance. Multiply by the number of threads per core to compute the total number of virtual CPUs to expose to the instance. If unset, the number of cores is inferred from the instance\'s nominal CPU count and the underlying platform\'s SMT width.
  final pulumi.Input<int?>? visibleCoreCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNestedVirtualization': ?enableNestedVirtualization,
      'enableUefiNetworking': ?enableUefiNetworking,
      'performanceMonitoringUnit': ?performanceMonitoringUnit,
      'threadsPerCore': ?threadsPerCore,
      'turboMode': ?turboMode,
      'visibleCoreCount': ?visibleCoreCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableNestedVirtualization: pulumi.decodeOptionalInput(
        map['enableNestedVirtualization'],
        pulumi.decodeBool,
      ),
      enableUefiNetworking: pulumi.decodeOptionalInput(
        map['enableUefiNetworking'],
        pulumi.decodeBool,
      ),
      performanceMonitoringUnit: pulumi.decodeOptionalInput(
        map['performanceMonitoringUnit'],
        pulumi.decodeString,
      ),
      threadsPerCore: pulumi.decodeOptionalInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
      turboMode: pulumi.decodeOptionalInput(
        map['turboMode'],
        pulumi.decodeString,
      ),
      visibleCoreCount: pulumi.decodeOptionalInput(
        map['visibleCoreCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
