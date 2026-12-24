// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleetspace_account_properties_global_database_account_properties.dart';

/// {@template pulumi_cosmosdb_fleetspace_account_args_doc}
/// The set of arguments for FleetspaceAccount.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_fleetspace_account_args_doc}
class const FleetspaceAccountArgs({
  /// Cosmos DB fleet name. Needs to be unique under a subscription.
  required final pulumi.Input<String> fleetName,

  /// Cosmos DB fleetspace account name.
  final pulumi.Input<String?>? fleetspaceAccountName,

  /// Cosmos DB fleetspace name. Needs to be unique under a fleet.
  required final pulumi.Input<String> fleetspaceName,

  /// Configuration for fleetspace Account in the fleetspace.
  final pulumi.Input<
    FleetspaceAccountPropertiesGlobalDatabaseAccountProperties?
  >?
  globalDatabaseAccountProperties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'fleetspaceAccountName': ?fleetspaceAccountName,
      'fleetspaceName': fleetspaceName,
      'globalDatabaseAccountProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FleetspaceAccountPropertiesGlobalDatabaseAccountProperties,
            Map<String, dynamic>
          >(globalDatabaseAccountProperties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceAccountName: pulumi.decodeOptionalInput(
        map['fleetspaceAccountName'],
        pulumi.decodeString,
      ),
      fleetspaceName: pulumi.decodeInput(
        map['fleetspaceName'],
        pulumi.decodeString,
      ),
      globalDatabaseAccountProperties: pulumi.decodeOptionalObjectInput(
        map['globalDatabaseAccountProperties'],
        FleetspaceAccountPropertiesGlobalDatabaseAccountProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
