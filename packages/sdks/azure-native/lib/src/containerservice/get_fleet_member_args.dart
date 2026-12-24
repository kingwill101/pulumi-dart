// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_fleet_member_args_doc}
/// Arguments for getFleetMember.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_fleet_member_args_doc}
class const GetFleetMemberArgs({
  /// The name of the Fleet member resource.
  required final pulumi.Input<String> fleetMemberName,

  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetMemberName': fleetMemberName,
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetMemberName: pulumi.decodeInput(
        map['fleetMemberName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
