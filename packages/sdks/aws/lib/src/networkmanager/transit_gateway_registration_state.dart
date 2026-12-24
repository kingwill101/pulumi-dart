// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TransitGatewayRegistration resources.
class const TransitGatewayRegistrationState({
  /// ID of the Global Network to register to.
  final pulumi.Input<String?>? globalNetworkId,

  /// ARN of the Transit Gateway to register.
  final pulumi.Input<String?>? transitGatewayArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'globalNetworkId': ?globalNetworkId,
      'transitGatewayArn': ?transitGatewayArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      transitGatewayArn: pulumi.decodeOptionalInput(
        map['transitGatewayArn'],
        pulumi.decodeString,
      ),
    );
  }
}
