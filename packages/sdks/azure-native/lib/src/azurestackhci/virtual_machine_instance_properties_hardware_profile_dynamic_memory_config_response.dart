// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic memory config
class const VirtualMachineInstancePropertiesHardwareProfileDynamicMemoryConfigResponse({
  /// Maximum memory in MB
  final pulumi.Input<double?>? maximumMemoryMB,

  /// Minimum memory in MB
  final pulumi.Input<double?>? minimumMemoryMB,

  /// Defines the amount of extra memory that should be reserved for a virtual machine instance at runtime, as a percentage of the total memory that the virtual machine instance is thought to need. This only applies to virtual systems with dynamic memory enabled. This property can be in the range of 5 to 2000.
  final pulumi.Input<int?>? targetMemoryBuffer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maximumMemoryMB': ?maximumMemoryMB,
      'minimumMemoryMB': ?minimumMemoryMB,
      'targetMemoryBuffer': ?targetMemoryBuffer,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maximumMemoryMB: pulumi.decodeOptionalInput(
        map['maximumMemoryMB'],
        pulumi.decodeNumber,
      ),
      minimumMemoryMB: pulumi.decodeOptionalInput(
        map['minimumMemoryMB'],
        pulumi.decodeNumber,
      ),
      targetMemoryBuffer: pulumi.decodeOptionalInput(
        map['targetMemoryBuffer'],
        pulumi.decodeInt,
      ),
    );
  }
}
