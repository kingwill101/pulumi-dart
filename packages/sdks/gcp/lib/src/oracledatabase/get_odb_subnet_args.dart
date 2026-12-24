// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_oracledatabase_get_odb_subnet_get_odb_subnet_args_doc}
/// Arguments for getOdbSubnet.
/// {@endtemplate}
/// {@macro pulumi_oracledatabase_get_odb_subnet_get_odb_subnet_args_doc}
class const GetOdbSubnetArgs({
  /// The location of the resource.
  required final pulumi.Input<String> location,

  /// The ID of the ODB Subnet.
  required final pulumi.Input<String> odbSubnetId,

  /// The ID of the parent ODB Network.
  required final pulumi.Input<String> odbnetwork,

  /// The project to which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'odbSubnetId': odbSubnetId,
      'odbnetwork': odbnetwork,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      odbSubnetId: pulumi.decodeInput(map['odbSubnetId'], pulumi.decodeString),
      odbnetwork: pulumi.decodeInput(map['odbnetwork'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
