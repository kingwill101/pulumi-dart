// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workgroup_endpoint_vpc_endpoint_network_interface.dart';

class const GetWorkgroupEndpointVpcEndpoint({
  /// The network interfaces of the endpoint.. See `Network Interface` below.
  required final pulumi.Input<
    List<GetWorkgroupEndpointVpcEndpointNetworkInterface>
  >
  networkInterfaces,

  /// The DNS address of the VPC endpoint.
  required final pulumi.Input<String> vpcEndpointId,

  /// The port that Amazon Redshift Serverless listens on.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          pulumi.Input.mapInputValue<
            List<GetWorkgroupEndpointVpcEndpointNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkgroupEndpointVpcEndpointNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcEndpointId': vpcEndpointId,
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaces: pulumi.decodeInput(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkgroupEndpointVpcEndpointNetworkInterface.fromMap,
        ),
      ),
      vpcEndpointId: pulumi.decodeInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
