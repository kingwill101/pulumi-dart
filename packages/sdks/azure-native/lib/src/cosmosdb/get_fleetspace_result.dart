// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleetspace_properties_response_throughput_pool_configuration.dart';
import 'system_data_response.dart';

/// Result data returned by getFleetspace.
class const GetFleetspaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of data regions assigned to the fleetspace. Eg [westus2]
  final List<String>? dataRegions,

  /// The kind of API this fleetspace belongs to. Acceptable values: 'NoSQL'
  final String? fleetspaceApiKind,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// A provisioning state of the Fleetspace.
  final String? provisioningState,

  /// Service Tier for the fleetspace. GeneralPurpose types refers to single write region accounts that can be added to this fleetspace, whereas BusinessCritical refers to multi write region.
  final String? serviceTier,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Configuration for throughput pool in the fleetspace.
  final FleetspacePropertiesResponseThroughputPoolConfiguration?
  throughputPoolConfiguration,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'dataRegions': ?dataRegions,
      'fleetspaceApiKind': ?fleetspaceApiKind,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceTier': ?serviceTier,
      'systemData': ?systemData?.toMap(),
      'throughputPoolConfiguration': ?throughputPoolConfiguration?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dataRegions: pulumi.decodeOptional(
        map['dataRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fleetspaceApiKind: pulumi.decodeOptional(
        map['fleetspaceApiKind'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceTier: pulumi.decodeOptional(
        map['serviceTier'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      throughputPoolConfiguration: pulumi.decodeNullableObject(
        map['throughputPoolConfiguration'],
        FleetspacePropertiesResponseThroughputPoolConfiguration.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
