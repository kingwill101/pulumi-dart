// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appstream_fleet_stack_association_fleet_stack_association_args_doc}
/// The set of arguments for FleetStackAssociation.
/// {@endtemplate}
/// {@macro pulumi_appstream_fleet_stack_association_fleet_stack_association_args_doc}
class const FleetStackAssociationArgs({
  /// Name of the fleet.
  required final pulumi.Input<String> fleetName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the stack.
  required final pulumi.Input<String> stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'region': ?region,
      'stackName': stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stackName: pulumi.decodeInput(map['stackName'], pulumi.decodeString),
    );
  }
}
