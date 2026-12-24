// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_subnet_cidr_reservation_subnet_cidr_reservation_args_doc}
/// The set of arguments for SubnetCidrReservation.
/// {@endtemplate}
/// {@macro pulumi_ec2_subnet_cidr_reservation_subnet_cidr_reservation_args_doc}
class const SubnetCidrReservationArgs({
  /// The CIDR block for the reservation.
  required final pulumi.Input<String> cidrBlock,

  /// A brief description of the reservation.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The type of reservation to create. Valid values: `explicit`, `prefix`
  required final pulumi.Input<String> reservationType,

  /// The ID of the subnet to create the reservation for.
  required final pulumi.Input<String> subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlock': cidrBlock,
      'description': ?description,
      'region': ?region,
      'reservationType': reservationType,
      'subnetId': subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlock: pulumi.decodeInput(map['cidrBlock'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reservationType: pulumi.decodeInput(
        map['reservationType'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
    );
  }
}
