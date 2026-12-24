// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_connection_vpc_destination.dart';

class const GetActionGatewayConnectionVpc({
  /// The private hosts the connection's calls may reach, each with `host`, `port`, and `allowedIpCidrs`.
  required final pulumi.Input<List<GetActionGatewayConnectionVpcDestination>>
  destinations,

  /// The region of the VPC.
  required final pulumi.Input<String> region,

  /// The UUID of the VPC.
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<GetActionGatewayConnectionVpcDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  GetActionGatewayConnectionVpcDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': region,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayConnectionVpcDestination.fromMap,
        ),
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
