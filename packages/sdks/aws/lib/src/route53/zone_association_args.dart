// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_zone_association_zone_association_args_doc}
/// The set of arguments for ZoneAssociation.
/// {@endtemplate}
/// {@macro pulumi_route53_zone_association_zone_association_args_doc}
class const ZoneAssociationArgs({
  /// The VPC to associate with the private hosted zone.
  required final pulumi.Input<String> vpcId,

  /// The VPC's region. Defaults to the region of the AWS provider.
  final pulumi.Input<String?>? vpcRegion,

  /// The private hosted zone to associate.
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
