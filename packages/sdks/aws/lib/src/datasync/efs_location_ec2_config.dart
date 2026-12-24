// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EfsLocationEc2Config({
  /// List of ARNs of the EC2 Security Groups that are associated with the EFS Mount Target.
  required final pulumi.Input<List<String>> securityGroupArns,

  /// ARN of the EC2 Subnet that is associated with the EFS Mount Target.
  required final pulumi.Input<String> subnetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'securityGroupArns': securityGroupArns,
      'subnetArn': subnetArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      securityGroupArns: pulumi.decodeInput(
        map['securityGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetArn: pulumi.decodeInput(map['subnetArn'], pulumi.decodeString),
    );
  }
}
