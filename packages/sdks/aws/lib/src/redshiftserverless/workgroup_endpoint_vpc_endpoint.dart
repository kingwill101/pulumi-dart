// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workgroup_endpoint_vpc_endpoint_network_interface.dart';

class const WorkgroupEndpointVpcEndpoint({
  /// The network interfaces of the endpoint.. See `Network Interface` below.
  final pulumi.Input<List<WorkgroupEndpointVpcEndpointNetworkInterface>?>?
  networkInterfaces,

  /// The DNS address of the VPC endpoint.
  final pulumi.Input<String?>? vpcEndpointId,

  /// The port that Amazon Redshift Serverless listens on.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkgroupEndpointVpcEndpointNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  WorkgroupEndpointVpcEndpointNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcEndpointId': ?vpcEndpointId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaces: pulumi.decodeOptionalInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkgroupEndpointVpcEndpointNetworkInterface.fromMap,
        ),
      ),
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
