// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_fleet_analytic_args_doc}
/// Arguments for getFleetAnalytic.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_fleet_analytic_args_doc}
class const GetFleetAnalyticArgs({
  /// Cosmos DB fleetAnalytics name.
  required final pulumi.Input<String> fleetAnalyticsName,

  /// Cosmos DB fleet name. Needs to be unique under a subscription.
  required final pulumi.Input<String> fleetName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetAnalyticsName': fleetAnalyticsName,
      'fleetName': fleetName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetAnalyticsName: pulumi.decodeInput(
        map['fleetAnalyticsName'],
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
