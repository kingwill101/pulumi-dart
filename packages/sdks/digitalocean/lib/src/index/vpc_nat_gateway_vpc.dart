// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcNatGatewayVpc({
  /// Boolean flag indicating if this should be the default gateway in this VPC
  final pulumi.Input<bool?>? defaultGateway,

  /// The private IP of the VPC NAT Gateway
  final pulumi.Input<String?>? gatewayIp,

  /// The ID of the ingress subnet in the VPC
  final pulumi.Input<String?>? subnetUuid,

  /// The ID of the ingress VPC
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultGateway': ?defaultGateway,
      'gatewayIp': ?gatewayIp,
      'subnetUuid': ?subnetUuid,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultGateway: pulumi.decodeOptionalInput(
        map['defaultGateway'],
        pulumi.decodeBool,
      ),
      gatewayIp: pulumi.decodeOptionalInput(
        map['gatewayIp'],
        pulumi.decodeString,
      ),
      subnetUuid: pulumi.decodeOptionalInput(
        map['subnetUuid'],
        pulumi.decodeString,
      ),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
