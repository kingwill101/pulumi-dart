// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFleetComputeConfiguration({
  /// Amount of disk space of the instance type included in the fleet.
  required final pulumi.Input<int> disk,

  /// EC2 instance type in the fleet.
  required final pulumi.Input<String> instanceType,

  /// Machine type of the instance type included in the fleet.
  required final pulumi.Input<String> machineType,

  /// Amount of memory of the instance type included in the fleet.
  required final pulumi.Input<int> memory,

  /// Number of vCPUs of the instance type included in the fleet.
  required final pulumi.Input<int> vcpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disk': disk,
      'instanceType': instanceType,
      'machineType': machineType,
      'memory': memory,
      'vcpu': vcpu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeInt),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      vcpu: pulumi.decodeInput(map['vcpu'], pulumi.decodeInt),
    );
  }
}
