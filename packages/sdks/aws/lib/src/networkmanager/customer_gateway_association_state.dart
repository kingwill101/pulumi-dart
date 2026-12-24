// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomerGatewayAssociation resources.
class const CustomerGatewayAssociationState({
  /// ARN of the customer gateway.
  final pulumi.Input<String?>? customerGatewayArn,

  /// ID of the device.
  final pulumi.Input<String?>? deviceId,

  /// ID of the global network.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? globalNetworkId,

  /// ID of the link.
  final pulumi.Input<String?>? linkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerGatewayArn': ?customerGatewayArn,
      'deviceId': ?deviceId,
      'globalNetworkId': ?globalNetworkId,
      'linkId': ?linkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerGatewayArn: pulumi.decodeOptionalInput(
        map['customerGatewayArn'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeOptionalInput(
        map['deviceId'],
        pulumi.decodeString,
      ),
      globalNetworkId: pulumi.decodeOptionalInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
    );
  }
}
