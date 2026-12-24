// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_status_detail_response.dart';
import 'stop_on_disconnect_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPool.
class const GetPoolResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Indicates the number of provisioned Dev Boxes in this pool.
  final int? devBoxCount,

  /// Name of a Dev Box definition in parent Project of this Pool
  final String? devBoxDefinitionName,

  /// The display name of the pool.
  final String? displayName,

  /// Overall health status of the Pool. Indicates whether or not the Pool is available to create Dev Boxes.
  final String? healthStatus,

  /// Details on the Pool health status to help diagnose issues. This is only populated when the pool status indicates the pool is in a non-healthy state
  final List<HealthStatusDetailResponse>? healthStatusDetails,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Specifies the license type indicating the caller has already acquired licenses for the Dev Boxes that will be created.
  final String? licenseType,

  /// Indicates whether owners of Dev Boxes in this pool are added as local administrators on the Dev Box.
  final String? localAdministrator,

  /// The geo-location where the resource lives
  final String? location,

  /// The regions of the managed virtual network (required when managedNetworkType is Managed).
  final List<String>? managedVirtualNetworkRegions,

  /// The name of the resource
  final String? name,

  /// Name of a Network Connection in parent Project of this Pool
  final String? networkConnectionName,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Indicates whether Dev Boxes in this pool are created with single sign on enabled. The also requires that single sign on be enabled on the tenant.
  final String? singleSignOnStatus,

  /// Stop on disconnect configuration settings for Dev Boxes created in this pool.
  final StopOnDisconnectConfigurationResponse? stopOnDisconnect,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Indicates whether the pool uses a Virtual Network managed by Microsoft or a customer provided network.
  final String? virtualNetworkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'devBoxCount': ?devBoxCount,
      'devBoxDefinitionName': ?devBoxDefinitionName,
      'displayName': ?displayName,
      'healthStatus': ?healthStatus,
      'healthStatusDetails': ?switch (healthStatusDetails) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            HealthStatusDetailResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'licenseType': ?licenseType,
      'localAdministrator': ?localAdministrator,
      'location': ?location,
      'managedVirtualNetworkRegions': ?managedVirtualNetworkRegions,
      'name': ?name,
      'networkConnectionName': ?networkConnectionName,
      'provisioningState': ?provisioningState,
      'singleSignOnStatus': ?singleSignOnStatus,
      'stopOnDisconnect': ?stopOnDisconnect?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'virtualNetworkType': ?virtualNetworkType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      devBoxCount: pulumi.decodeOptional(map['devBoxCount'], pulumi.decodeInt),
      devBoxDefinitionName: pulumi.decodeOptional(
        map['devBoxDefinitionName'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptional(
        map['healthStatus'],
        pulumi.decodeString,
      ),
      healthStatusDetails: pulumi.decodeOptional(
        map['healthStatusDetails'],
        (value) =>
            pulumi.decodeObjectList(value, HealthStatusDetailResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      localAdministrator: pulumi.decodeOptional(
        map['localAdministrator'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedVirtualNetworkRegions: pulumi.decodeOptional(
        map['managedVirtualNetworkRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkConnectionName: pulumi.decodeOptional(
        map['networkConnectionName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      singleSignOnStatus: pulumi.decodeOptional(
        map['singleSignOnStatus'],
        pulumi.decodeString,
      ),
      stopOnDisconnect: pulumi.decodeNullableObject(
        map['stopOnDisconnect'],
        StopOnDisconnectConfigurationResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkType: pulumi.decodeOptional(
        map['virtualNetworkType'],
        pulumi.decodeString,
      ),
    );
  }
}
