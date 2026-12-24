// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcEndpointSubnetAssociation resources.
class const VpcEndpointSubnetAssociationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the subnet to be associated with the VPC endpoint.
  final pulumi.Input<String?>? subnetId,

  /// ID of the VPC endpoint with which the subnet will be associated.
  final pulumi.Input<String?>? vpcEndpointId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'subnetId': ?subnetId,
      'vpcEndpointId': ?vpcEndpointId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
    );
  }
}
