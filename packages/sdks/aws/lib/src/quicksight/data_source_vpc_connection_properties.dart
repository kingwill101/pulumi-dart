// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSourceVpcConnectionProperties({
  /// ARN for the VPC connection.
  required final pulumi.Input<String> vpcConnectionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcConnectionArn': vpcConnectionArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcConnectionArn: pulumi.decodeInput(
        map['vpcConnectionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
