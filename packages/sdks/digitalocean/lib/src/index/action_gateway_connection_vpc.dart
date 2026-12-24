// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_gateway_connection_vpc_destination.dart';

class const ActionGatewayConnectionVpc({
  /// One or more private hosts the connection's calls may reach.
  required final pulumi.Input<List<ActionGatewayConnectionVpcDestination>>
  destinations,

  /// The region of the connection's VPC.
  final pulumi.Input<String?>? region,

  /// The UUID of a VPC owned by your team.
  required final pulumi.Input<String> vpcUuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations':
          pulumi.Input.mapInputValue<
            List<ActionGatewayConnectionVpcDestination>,
            List<Map<String, dynamic>>
          >(
            destinations,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGatewayConnectionVpcDestination,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'vpcUuid': vpcUuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeObjectList(
          value,
          ActionGatewayConnectionVpcDestination.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      vpcUuid: pulumi.decodeInput(map['vpcUuid'], pulumi.decodeString),
    );
  }
}
