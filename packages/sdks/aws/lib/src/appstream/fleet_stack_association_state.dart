// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FleetStackAssociation resources.
class const FleetStackAssociationState({
  /// Name of the fleet.
  final pulumi.Input<String?>? fleetName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the stack.
  final pulumi.Input<String?>? stackName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': ?fleetName,
      'region': ?region,
      'stackName': ?stackName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeOptionalInput(
        map['fleetName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      stackName: pulumi.decodeOptionalInput(
        map['stackName'],
        pulumi.decodeString,
      ),
    );
  }
}
