// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the hardware settings for the virtual machine.
class const HardwareProfileResponse({
  /// Gets or sets a value indicating whether virtual processors can be added while this virtual machine is running.
  required final pulumi.Input<bool> cpuHotAddEnabled,

  /// Gets or sets a value indicating whether virtual processors can be removed while this virtual machine is running.
  required final pulumi.Input<bool> cpuHotRemoveEnabled,

  /// Gets or sets a value indicating whether memory can be added while this virtual machine is running.
  required final pulumi.Input<bool> memoryHotAddEnabled,

  /// Gets or sets memory size in MBs for the vm.
  final pulumi.Input<int?>? memorySizeMB,

  /// Gets or sets the number of vCPUs for the vm.
  final pulumi.Input<int?>? numCPUs,

  /// Gets or sets the number of cores per socket for the vm. Defaults to 1 if unspecified.
  final pulumi.Input<int?>? numCoresPerSocket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuHotAddEnabled': cpuHotAddEnabled,
      'cpuHotRemoveEnabled': cpuHotRemoveEnabled,
      'memoryHotAddEnabled': memoryHotAddEnabled,
      'memorySizeMB': ?memorySizeMB,
      'numCPUs': ?numCPUs,
      'numCoresPerSocket': ?numCoresPerSocket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuHotAddEnabled: pulumi.decodeInput(
        map['cpuHotAddEnabled'],
        pulumi.decodeBool,
      ),
      cpuHotRemoveEnabled: pulumi.decodeInput(
        map['cpuHotRemoveEnabled'],
        pulumi.decodeBool,
      ),
      memoryHotAddEnabled: pulumi.decodeInput(
        map['memoryHotAddEnabled'],
        pulumi.decodeBool,
      ),
      memorySizeMB: pulumi.decodeOptionalInput(
        map['memorySizeMB'],
        pulumi.decodeInt,
      ),
      numCPUs: pulumi.decodeOptionalInput(map['numCPUs'], pulumi.decodeInt),
      numCoresPerSocket: pulumi.decodeOptionalInput(
        map['numCoresPerSocket'],
        pulumi.decodeInt,
      ),
    );
  }
}
