// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_customer_gateway_association_customer_gateway_association_args_doc}
/// The set of arguments for CustomerGatewayAssociation.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_customer_gateway_association_customer_gateway_association_args_doc}
class const CustomerGatewayAssociationArgs({
  /// ARN of the customer gateway.
  required final pulumi.Input<String> customerGatewayArn,

  /// ID of the device.
  required final pulumi.Input<String> deviceId,

  /// ID of the global network.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> globalNetworkId,

  /// ID of the link.
  final pulumi.Input<String?>? linkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerGatewayArn': customerGatewayArn,
      'deviceId': deviceId,
      'globalNetworkId': globalNetworkId,
      'linkId': ?linkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerGatewayArn: pulumi.decodeInput(
        map['customerGatewayArn'],
        pulumi.decodeString,
      ),
      deviceId: pulumi.decodeInput(map['deviceId'], pulumi.decodeString),
      globalNetworkId: pulumi.decodeInput(
        map['globalNetworkId'],
        pulumi.decodeString,
      ),
      linkId: pulumi.decodeOptionalInput(map['linkId'], pulumi.decodeString),
    );
  }
}
