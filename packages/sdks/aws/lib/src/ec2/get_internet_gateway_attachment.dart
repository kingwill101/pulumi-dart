// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInternetGatewayAttachment({
  /// Current state of the attachment between the gateway and the VPC. Present only if a VPC is attached
  required final pulumi.Input<String> state,

  /// ID of an attached VPC.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'state': state, 'vpcId': vpcId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
