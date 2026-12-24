// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVpcNatGatewayVpc({
  /// Indicates if this is the default VPC NAT Gateway in the VPC
  required final pulumi.Input<bool> defaultGateway,

  /// Gateway IP of the VPC NAT Gateway
  required final pulumi.Input<String> gatewayIp,

  /// ID of the ingress subnet in the VPC
  required final pulumi.Input<String> subnetUuid,

  /// ID of the ingress VPC
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultGateway': defaultGateway,
      'gatewayIp': gatewayIp,
      'subnetUuid': subnetUuid,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultGateway: pulumi.decodeInput(
        map['defaultGateway'],
        pulumi.decodeBool,
      ),
      gatewayIp: pulumi.decodeInput(map['gatewayIp'], pulumi.decodeString),
      subnetUuid: pulumi.decodeInput(map['subnetUuid'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
