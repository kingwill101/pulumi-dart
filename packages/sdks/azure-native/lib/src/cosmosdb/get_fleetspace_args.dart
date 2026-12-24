// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_fleetspace_args_doc}
/// Arguments for getFleetspace.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_fleetspace_args_doc}
class const GetFleetspaceArgs({
  /// Cosmos DB fleet name. Needs to be unique under a subscription.
  required final pulumi.Input<String> fleetName,

  /// Cosmos DB fleetspace name. Needs to be unique under a fleet.
  required final pulumi.Input<String> fleetspaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'fleetspaceName': fleetspaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceName: pulumi.decodeInput(
        map['fleetspaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
