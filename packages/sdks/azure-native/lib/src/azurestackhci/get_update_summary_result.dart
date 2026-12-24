// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getUpdateSummary.
class const GetUpdateSummaryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Current OEM Version.
  final String? currentOemVersion,

  /// Current Sbe version of the stamp.
  final String? currentSbeVersion,

  /// Current Solution Bundle version of the stamp.
  final String? currentVersion,

  /// Name of the hardware model.
  final String? hardwareModel,

  /// Last time the package-specific checks were run.
  final String? healthCheckDate,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Last time the update service successfully checked for updates
  final String? lastChecked,

  /// Last time an update installation completed successfully.
  final String? lastUpdated,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// OEM family name.
  final String? oemFamily,

  /// Provisioning state of the UpdateSummaries proxy resource.
  final String? provisioningState,

  /// Overall update state of the stamp.
  final String? state,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'currentOemVersion': ?currentOemVersion,
      'currentSbeVersion': ?currentSbeVersion,
      'currentVersion': ?currentVersion,
      'hardwareModel': ?hardwareModel,
      'healthCheckDate': ?healthCheckDate,
      'id': ?id,
      'lastChecked': ?lastChecked,
      'lastUpdated': ?lastUpdated,
      'location': ?location,
      'name': ?name,
      'oemFamily': ?oemFamily,
      'provisioningState': ?provisioningState,
      'state': ?state,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      currentOemVersion: pulumi.decodeOptional(
        map['currentOemVersion'],
        pulumi.decodeString,
      ),
      currentSbeVersion: pulumi.decodeOptional(
        map['currentSbeVersion'],
        pulumi.decodeString,
      ),
      currentVersion: pulumi.decodeOptional(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      hardwareModel: pulumi.decodeOptional(
        map['hardwareModel'],
        pulumi.decodeString,
      ),
      healthCheckDate: pulumi.decodeOptional(
        map['healthCheckDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastChecked: pulumi.decodeOptional(
        map['lastChecked'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      oemFamily: pulumi.decodeOptional(map['oemFamily'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
