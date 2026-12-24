// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SubnetNatGatewayAssociation resources.
class const SubnetNatGatewayAssociationState({
  /// The ID of the NAT Gateway which should be associated with the Subnet. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? natGatewayId,

  /// The ID of the Subnet. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'natGatewayId': ?natGatewayId,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      natGatewayId: pulumi.decodeOptionalInput(
        map['natGatewayId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
