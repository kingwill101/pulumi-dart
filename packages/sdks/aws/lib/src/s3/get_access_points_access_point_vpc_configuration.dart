// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAccessPointsAccessPointVpcConfiguration({
  /// Access point will only allow connections from this VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcId': vpcId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString));
  }
}
