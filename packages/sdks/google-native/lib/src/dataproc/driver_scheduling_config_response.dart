// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Driver scheduling configuration.
class const DriverSchedulingConfigResponse({
  /// The amount of memory in MB the driver is requesting.
  required final pulumi.Input<int> memoryMb,

  /// The number of vCPUs the driver is requesting.
  required final pulumi.Input<int> vcores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'memoryMb': memoryMb, 'vcores': vcores};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memoryMb: pulumi.decodeInput(map['memoryMb'], pulumi.decodeInt),
      vcores: pulumi.decodeInput(map['vcores'], pulumi.decodeInt),
    );
  }
}
