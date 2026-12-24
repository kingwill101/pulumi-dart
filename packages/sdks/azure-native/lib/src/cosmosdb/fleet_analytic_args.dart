// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_fleet_analytic_args_doc}
/// The set of arguments for FleetAnalytic.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_fleet_analytic_args_doc}
class const FleetAnalyticArgs({
  /// Cosmos DB fleetAnalytics name.
  final pulumi.Input<String?>? fleetAnalyticsName,

  /// Cosmos DB fleet name. Needs to be unique under a subscription.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The type of the fleet analytics resource.
  final pulumi.Input<dynamic>? storageLocationType,

  /// The unique identifier of the fleet analytics resource.
  final pulumi.Input<String?>? storageLocationUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetAnalyticsName': ?fleetAnalyticsName,
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
      'storageLocationType': ?storageLocationType,
      'storageLocationUri': ?storageLocationUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetAnalyticsName: pulumi.decodeOptionalInput(
        map['fleetAnalyticsName'],
        pulumi.decodeString,
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageLocationType: pulumi.decodeOptionalInput(
        map['storageLocationType'],
        (value) => value,
      ),
      storageLocationUri: pulumi.decodeOptionalInput(
        map['storageLocationUri'],
        pulumi.decodeString,
      ),
    );
  }
}
