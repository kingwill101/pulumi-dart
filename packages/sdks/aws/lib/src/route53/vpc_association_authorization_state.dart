// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcAssociationAuthorization resources.
class const VpcAssociationAuthorizationState({
  /// The VPC to authorize for association with the private hosted zone.
  final pulumi.Input<String?>? vpcId,

  /// The VPC's region. Defaults to the region of the AWS provider.
  final pulumi.Input<String?>? vpcRegion,

  /// The ID of the private hosted zone that you want to authorize associating a VPC with.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcId': ?vpcId,
      'vpcRegion': ?vpcRegion,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcRegion: pulumi.decodeOptionalInput(
        map['vpcRegion'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
