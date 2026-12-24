// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workgroup_endpoint_vpc_endpoint.dart';

class const GetWorkgroupEndpoint({
  /// The DNS address of the VPC endpoint.
  required final pulumi.Input<String> address,

  /// The port that Amazon Redshift Serverless listens on.
  required final pulumi.Input<int> port,

  /// The VPC endpoint or the Redshift Serverless workgroup. See `VPC Endpoint` below.
  required final pulumi.Input<List<GetWorkgroupEndpointVpcEndpoint>>
  vpcEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'port': port,
      'vpcEndpoints':
          pulumi.Input.mapInputValue<
            List<GetWorkgroupEndpointVpcEndpoint>,
            List<Map<String, dynamic>>
          >(
            vpcEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkgroupEndpointVpcEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      vpcEndpoints: pulumi.decodeInput(
        map['vpcEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkgroupEndpointVpcEndpoint.fromMap,
        ),
      ),
    );
  }
}
