// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ZoneAssociation resources.
class const ZoneAssociationState({
  /// The account ID of the account that created the hosted zone.
  final pulumi.Input<String?>? owningAccount,

  /// The VPC to associate with the private hosted zone.
  final pulumi.Input<String?>? vpcId,

  /// The VPC's region. Defaults to the region of the AWS provider.
  final pulumi.Input<String?>? vpcRegion,

  /// The private hosted zone to associate.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'owningAccount': ?owningAccount,
      'vpcId': ?vpcId,
      'vpcRegion': ?vpcRegion,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      owningAccount: pulumi.decodeOptionalInput(
        map['owningAccount'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
      vpcRegion: pulumi.decodeOptionalInput(
        map['vpcRegion'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
