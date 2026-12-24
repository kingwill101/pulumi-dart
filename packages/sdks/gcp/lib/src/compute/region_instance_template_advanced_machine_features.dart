// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceTemplateAdvancedMachineFeatures({
  /// Defines whether the instance should have nested virtualization enabled. Defaults to false.
  final pulumi.Input<bool?>? enableNestedVirtualization,

  /// Whether to enable UEFI networking for instance creation.
  final pulumi.Input<bool?>? enableUefiNetworking,

  /// [The PMU](https://cloud.google.com/compute/docs/pmu-overview) is a hardware component within the CPU core that monitors how the processor runs code. Valid values for the level of PMU are `STANDARD`, `ENHANCED`, and `ARCHITECTURAL`.
  ///
  /// &gt; **Note:** Early 8.X.0 provider versions dropped an explicitly configured `STANDARD` value when creating the resource. On affected resources the diff stays suppressed, so Terraform reports no changes. For `gcp.compute.Instance`, apply once with another level (`ENHANCED` or `ARCHITECTURAL`) and then again with `STANDARD`; this requires `allowStoppingForUpdate`. For instance templates the field is `ForceNew`, so use `pulumi up -replace=...` instead.
  final pulumi.Input<String?>? performanceMonitoringUnit,

  /// The number of threads per physical core. To disable [simultaneous multithreading (SMT)](https://cloud.google.com/compute/docs/instances/disabling-smt) set this to 1.
  final pulumi.Input<int?>? threadsPerCore,

  /// Turbo frequency mode to use for the instance. Supported modes are currently either `ALL_CORE_MAX` or unset (default).
  final pulumi.Input<String?>? turboMode,

  /// The number of physical cores to expose to an instance. [visible cores info (VC)](https://cloud.google.com/compute/docs/instances/customize-visible-cores).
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
