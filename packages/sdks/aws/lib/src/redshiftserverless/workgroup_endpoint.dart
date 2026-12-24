// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workgroup_endpoint_vpc_endpoint.dart';

class const WorkgroupEndpoint({
  /// The DNS address of the VPC endpoint.
  final pulumi.Input<String?>? address,

  /// The port number on which the cluster accepts incoming connections.
  final pulumi.Input<int?>? port,

  /// The VPC endpoint or the Redshift Serverless workgroup. See `VPC Endpoint` below.
  final pulumi.Input<List<WorkgroupEndpointVpcEndpoint>?>? vpcEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'port': ?port,
      'vpcEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkgroupEndpointVpcEndpoint>,
            List<Map<String, dynamic>>
          >(
            vpcEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  WorkgroupEndpointVpcEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      vpcEndpoints: pulumi.decodeOptionalInput(
        map['vpcEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkgroupEndpointVpcEndpoint.fromMap,
        ),
      ),
    );
  }
}
