// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceVpcLatticeConfiguration({
  /// Name of the port for a target group associated with the VPC Lattice configuration.
  required final pulumi.Input<String> portName,

  /// ARN of the IAM role to associate with this volume. This is the Amazon ECS infrastructure IAM role that is used to manage your AWS infrastructure.
  required final pulumi.Input<String> roleArn,

  /// Full ARN of the target group or groups associated with the VPC Lattice configuration.
  required final pulumi.Input<String> targetGroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portName': portName,
      'roleArn': roleArn,
      'targetGroupArn': targetGroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portName: pulumi.decodeInput(map['portName'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      targetGroupArn: pulumi.decodeInput(
        map['targetGroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
