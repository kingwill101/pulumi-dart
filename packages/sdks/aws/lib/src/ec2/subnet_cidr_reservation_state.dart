// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering SubnetCidrReservation resources.
class const SubnetCidrReservationState({
  /// The CIDR block for the reservation.
  final pulumi.Input<String?>? cidrBlock,

  /// A brief description of the reservation.
  final pulumi.Input<String?>? description,

  /// ID of the AWS account that owns this CIDR reservation.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The type of reservation to create. Valid values: `explicit`, `prefix`
  final pulumi.Input<String?>? reservationType,

  /// The ID of the subnet to create the reservation for.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': ?cidrBlock,
      'description': ?description,
      'ownerId': ?ownerId,
      'region': ?region,
      'reservationType': ?reservationType,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservationType: pulumi.decodeOptionalInput(
        map['reservationType'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
