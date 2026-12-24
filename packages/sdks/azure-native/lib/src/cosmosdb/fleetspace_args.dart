// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleetspace_properties_throughput_pool_configuration.dart';

/// {@template pulumi_cosmosdb_fleetspace_args_doc}
/// The set of arguments for Fleetspace.
/// {@endtemplate}
/// {@macro pulumi_cosmosdb_fleetspace_args_doc}
class const FleetspaceArgs({
  /// List of data regions assigned to the fleetspace. Eg [westus2]
  final pulumi.Input<List<String>?>? dataRegions,

  /// Cosmos DB fleet name. Needs to be unique under a subscription.
  required final pulumi.Input<String> fleetName,

  /// The kind of API this fleetspace belongs to. Acceptable values: 'NoSQL'
  final pulumi.Input<dynamic>? fleetspaceApiKind,

  /// Cosmos DB fleetspace name. Needs to be unique under a fleet.
  final pulumi.Input<String?>? fleetspaceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Service Tier for the fleetspace. GeneralPurpose types refers to single write region accounts that can be added to this fleetspace, whereas BusinessCritical refers to multi write region.
  final pulumi.Input<dynamic>? serviceTier,

  /// Configuration for throughput pool in the fleetspace.
  final pulumi.Input<FleetspacePropertiesThroughputPoolConfiguration?>?
  throughputPoolConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataRegions': ?dataRegions,
      'fleetName': fleetName,
      'fleetspaceApiKind': ?fleetspaceApiKind,
      'fleetspaceName': ?fleetspaceName,
      'resourceGroupName': resourceGroupName,
      'serviceTier': ?serviceTier,
      'throughputPoolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FleetspacePropertiesThroughputPoolConfiguration,
            Map<String, dynamic>
          >(throughputPoolConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataRegions: pulumi.decodeOptionalInput(
        map['dataRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      fleetspaceApiKind: pulumi.decodeOptionalInput(
        map['fleetspaceApiKind'],
        (value) => value,
      ),
      fleetspaceName: pulumi.decodeOptionalInput(
        map['fleetspaceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceTier: pulumi.decodeOptionalInput(
        map['serviceTier'],
        (value) => value,
      ),
      throughputPoolConfiguration: pulumi.decodeOptionalObjectInput(
        map['throughputPoolConfiguration'],
        FleetspacePropertiesThroughputPoolConfiguration.fromMap,
      ),
    );
  }
}
