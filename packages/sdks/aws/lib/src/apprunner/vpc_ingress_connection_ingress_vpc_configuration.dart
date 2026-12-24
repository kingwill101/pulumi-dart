// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcIngressConnectionIngressVpcConfiguration({
  /// ID of the VPC endpoint that your App Runner service connects to.
  final pulumi.Input<String?>? vpcEndpointId,

  /// ID of the VPC that is used for the VPC endpoint.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vpcEndpointId': ?vpcEndpointId, 'vpcId': ?vpcId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
