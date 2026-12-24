// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkAssociation resources.
class const NetworkAssociationState({
  /// The unique ID of the target network association.
  final pulumi.Input<String?>? associationId,

  /// The ID of the Client VPN endpoint.
  final pulumi.Input<String?>? clientVpnEndpointId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the subnet to associate with the Client VPN endpoint.
  final pulumi.Input<String?>? subnetId,

  /// The ID of the VPC in which the target subnet is located.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associationId': ?associationId,
      'clientVpnEndpointId': ?clientVpnEndpointId,
      'region': ?region,
      'subnetId': ?subnetId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associationId: pulumi.decodeOptionalInput(
        map['associationId'],
        pulumi.decodeString,
      ),
      clientVpnEndpointId: pulumi.decodeOptionalInput(
        map['clientVpnEndpointId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
