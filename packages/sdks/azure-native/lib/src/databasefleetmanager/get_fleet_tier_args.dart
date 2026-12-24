// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databasefleetmanager_get_fleet_tier_args_doc}
/// Arguments for getFleetTier.
/// {@endtemplate}
/// {@macro pulumi_databasefleetmanager_get_fleet_tier_args_doc}
class const GetFleetTierArgs({
  /// Name of the database fleet.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the tier.
  required final pulumi.Input<String> tierName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
      'tierName': tierName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tierName: pulumi.decodeInput(map['tierName'], pulumi.decodeString),
    );
  }
}
