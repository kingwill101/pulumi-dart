// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cosmosdb_get_fleetspace_account_args_doc}
/// Arguments for getFleetspaceAccount.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_get_fleetspace_account_args_doc}
class const GetFleetspaceAccountArgs({
  /// Cosmos DB fleet name. Needs to be unique under a subscription.
  required final pulumi.Input<String> fleetName,

  /// Cosmos DB fleetspace account name.
  required final pulumi.Input<String> fleetspaceAccountName,

  /// Cosmos DB fleetspace name. Needs to be unique under a fleet.
  required final pulumi.Input<String> fleetspaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'fleetspaceAccountName': fleetspaceAccountName,
      'fleetspaceName': fleetspaceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceAccountName: pulumi.decodeInput(
        map['fleetspaceAccountName'],
        pulumi.decodeString,
      ),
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
