// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolNodeConfigAdvancedMachineFeature({
  /// Whether the node should have nested virtualization enabled.
  required final pulumi.Input<bool> enableNestedVirtualization,

  /// Level of Performance Monitoring Unit (PMU) requested. If unset, no access to the PMU is assumed. For existing node pools with no PMU, setting STANDARD may not produce a diff; recreate the node pool to apply it.
  required final pulumi.Input<String> performanceMonitoringUnit,

  /// The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed.
  required final pulumi.Input<int> threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNestedVirtualization': enableNestedVirtualization,
      'performanceMonitoringUnit': performanceMonitoringUnit,
      'threadsPerCore': threadsPerCore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableNestedVirtualization: pulumi.decodeInput(
        map['enableNestedVirtualization'],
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
    );
  }
}
