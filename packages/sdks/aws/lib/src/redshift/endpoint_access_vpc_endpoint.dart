// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_access_vpc_endpoint_network_interface.dart';

class const EndpointAccessVpcEndpoint({
  /// One or more network interfaces of the endpoint. Also known as an interface endpoint. See details below.
  final pulumi.Input<List<EndpointAccessVpcEndpointNetworkInterface>?>?
  networkInterfaces,

  /// The connection endpoint ID for connecting an Amazon Redshift cluster through the proxy.
  final pulumi.Input<String?>? vpcEndpointId,

  /// The VPC identifier that the endpoint is associated.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointAccessVpcEndpointNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            networkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointAccessVpcEndpointNetworkInterface,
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
          EndpointAccessVpcEndpointNetworkInterface.fromMap,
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
