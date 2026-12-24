// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_tier_properties.dart';

/// {@template pulumi_databasefleetmanager_fleet_tier_args_doc}
/// The set of arguments for FleetTier.
/// {@endtemplate}
/// {@macro pulumi_databasefleetmanager_fleet_tier_args_doc}
class const FleetTierArgs({
  /// Name of the database fleet.
  required final pulumi.Input<String> fleetName,

  /// A Fleet tier properties.
  final pulumi.Input<FleetTierProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the tier.
  final pulumi.Input<String?>? tierName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FleetTierProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tierName': ?tierName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FleetTierProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tierName: pulumi.decodeOptionalInput(
        map['tierName'],
        pulumi.decodeString,
      ),
    );
  }
}
