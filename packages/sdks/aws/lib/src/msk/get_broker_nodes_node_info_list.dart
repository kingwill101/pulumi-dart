// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBrokerNodesNodeInfoList({
  /// Attached elastic network interface of the broker.
  required final pulumi.Input<String> attachedEniId,

  /// ID of the broker.
  required final pulumi.Input<double> brokerId,

  /// Client subnet to which this broker node belongs.
  required final pulumi.Input<String> clientSubnet,

  /// Client VPC IP address.
  required final pulumi.Input<String> clientVpcIpAddress,

  /// Set of endpoints for accessing the broker. This does not include ports.
  required final pulumi.Input<List<String>> endpoints,

  /// ARN of the node.
  required final pulumi.Input<String> nodeArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedEniId': attachedEniId,
      'brokerId': brokerId,
      'clientSubnet': clientSubnet,
      'clientVpcIpAddress': clientVpcIpAddress,
      'endpoints': endpoints,
      'nodeArn': nodeArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedEniId: pulumi.decodeInput(
        map['attachedEniId'],
        pulumi.decodeString,
      ),
      brokerId: pulumi.decodeInput(map['brokerId'], pulumi.decodeNumber),
      clientSubnet: pulumi.decodeInput(
        map['clientSubnet'],
        pulumi.decodeString,
      ),
      clientVpcIpAddress: pulumi.decodeInput(
        map['clientVpcIpAddress'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nodeArn: pulumi.decodeInput(map['nodeArn'], pulumi.decodeString),
    );
  }
}
