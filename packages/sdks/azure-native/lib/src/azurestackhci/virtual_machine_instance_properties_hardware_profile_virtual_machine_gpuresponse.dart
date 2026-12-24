// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GPU properties - describes the GPU configuration.
class const VirtualMachineInstancePropertiesHardwareProfileVirtualMachineGPUResponse({
  /// GPU assignment type
  required final pulumi.Input<String> assignmentType,

  /// Name of the GPU
  final pulumi.Input<String?>? gpuName,

  /// Size of gpu partition in MB for GPU-P
  final pulumi.Input<double?>? partitionSizeMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignmentType': assignmentType,
      'gpuName': ?gpuName,
      'partitionSizeMB': ?partitionSizeMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignmentType: pulumi.decodeInput(
        map['assignmentType'],
        pulumi.decodeString,
      ),
      gpuName: pulumi.decodeOptionalInput(map['gpuName'], pulumi.decodeString),
      partitionSizeMB: pulumi.decodeOptionalInput(
        map['partitionSizeMB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
