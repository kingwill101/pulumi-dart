// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RestoreWorkloadComputeInstanceRestorePropertiesAdvancedMachineFeatures({
  /// Optional. Whether to enable nested virtualization or not (default is false).
  final pulumi.Input<bool?>? enableNestedVirtualization,

  /// Optional. Whether to enable UEFI networking for instance creation.
  final pulumi.Input<bool?>? enableUefiNetworking,

  /// Optional. The number of threads per physical core.
  final pulumi.Input<int?>? threadsPerCore,

  /// Optional. The number of physical cores to expose to an instance.
  final pulumi.Input<int?>? visibleCoreCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableNestedVirtualization': ?enableNestedVirtualization,
      'enableUefiNetworking': ?enableUefiNetworking,
      'threadsPerCore': ?threadsPerCore,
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
      threadsPerCore: pulumi.decodeOptionalInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
      visibleCoreCount: pulumi.decodeOptionalInput(
        map['visibleCoreCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
