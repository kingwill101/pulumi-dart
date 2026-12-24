// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the hardware settings for the virtual machine.
class const HardwareProfile({
  /// Gets or sets memory size in MBs for the vm.
  final pulumi.Input<int?>? memorySizeMB,

  /// Gets or sets the number of vCPUs for the vm.
  final pulumi.Input<int?>? numCPUs,

  /// Gets or sets the number of cores per socket for the vm. Defaults to 1 if unspecified.
  final pulumi.Input<int?>? numCoresPerSocket,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memorySizeMB': ?memorySizeMB,
      'numCPUs': ?numCPUs,
      'numCoresPerSocket': ?numCoresPerSocket,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
