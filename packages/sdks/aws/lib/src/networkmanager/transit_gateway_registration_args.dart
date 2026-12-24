// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_transit_gateway_registration_transit_gateway_registration_args_doc}
/// The set of arguments for TransitGatewayRegistration.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_transit_gateway_registration_transit_gateway_registration_args_doc}
class const TransitGatewayRegistrationArgs({
  /// ID of the Global Network to register to.
  required final pulumi.Input<String> globalNetworkId,

  /// ARN of the Transit Gateway to register.
  required final pulumi.Input<String> transitGatewayArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalNetworkId': globalNetworkId,
      'transitGatewayArn': transitGatewayArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      transitGatewayArn: pulumi.decodeInput(
        map['transitGatewayArn'],
        pulumi.decodeString,
      ),
    );
  }
}
