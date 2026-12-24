// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_vpc_association_authorization_vpc_association_authorization_args_doc}
/// The set of arguments for VpcAssociationAuthorization.
/// {@endtemplate}
/// {@macro pulumi_route53_vpc_association_authorization_vpc_association_authorization_args_doc}
class const VpcAssociationAuthorizationArgs({
  /// The VPC to authorize for association with the private hosted zone.
  required final pulumi.Input<String> vpcId,

  /// The VPC's region. Defaults to the region of the AWS provider.
  final pulumi.Input<String?>? vpcRegion,

  /// The ID of the private hosted zone that you want to authorize associating a VPC with.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vpcId': vpcId,
      'vpcRegion': ?vpcRegion,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
      vpcRegion: pulumi.decodeOptionalInput(
        map['vpcRegion'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
