// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_plan_configuration_response.dart';
import 'error_detail_response.dart';
import 'managed_resource_group_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMonitor.
class const GetMonitorResult({
  /// The SAP monitor resources will be deployed in the SAP monitoring region. The subnet region should be same as the SAP monitoring region.
  final String? appLocation,

  /// App service plan configuration
  final AppServicePlanConfigurationResponse? appServicePlanConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Defines the SAP monitor errors.
  final ErrorDetailResponse? errors,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The managed service identities assigned to this resource.
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location where the resource lives
  final String? location,

  /// The ARM ID of the Log Analytics Workspace that is used for SAP monitoring.
  final String? logAnalyticsWorkspaceArmId,

  /// Managed resource group configuration
  final ManagedResourceGroupConfigurationResponse?
  managedResourceGroupConfiguration,

  /// The subnet which the SAP monitor will be deployed in
  final String? monitorSubnet,

  /// The ARM ID of the MSI used for SAP monitoring.
  final String? msiArmId,

  /// The name of the resource
  final String? name,

  /// State of provisioning of the SAP monitor.
  final String? provisioningState,

  /// Sets the routing preference of the SAP monitor. By default only RFC1918 traffic is routed to the customer VNET.
  final String? routingPreference,

  /// The ARM ID of the Storage account used for SAP monitoring.
  final String? storageAccountArmId,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Sets the preference for zone redundancy on resources created for the SAP monitor. By default resources will be created which do not support zone redundancy.
  final String? zoneRedundancyPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appLocation': ?appLocation,
      'appServicePlanConfiguration': ?appServicePlanConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'errors': ?errors?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'logAnalyticsWorkspaceArmId': ?logAnalyticsWorkspaceArmId,
      'managedResourceGroupConfiguration': ?managedResourceGroupConfiguration
          ?.toMap(),
      'monitorSubnet': ?monitorSubnet,
      'msiArmId': ?msiArmId,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'routingPreference': ?routingPreference,
      'storageAccountArmId': ?storageAccountArmId,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zoneRedundancyPreference': ?zoneRedundancyPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appLocation: pulumi.decodeOptional(
        map['appLocation'],
        pulumi.decodeString,
      ),
      appServicePlanConfiguration: pulumi.decodeNullableObject(
        map['appServicePlanConfiguration'],
        AppServicePlanConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeNullableObject(
        map['errors'],
        ErrorDetailResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      logAnalyticsWorkspaceArmId: pulumi.decodeOptional(
        map['logAnalyticsWorkspaceArmId'],
        pulumi.decodeString,
      ),
      managedResourceGroupConfiguration: pulumi.decodeNullableObject(
        map['managedResourceGroupConfiguration'],
        ManagedResourceGroupConfigurationResponse.fromMap,
      ),
      monitorSubnet: pulumi.decodeOptional(
        map['monitorSubnet'],
        pulumi.decodeString,
      ),
      msiArmId: pulumi.decodeOptional(map['msiArmId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      routingPreference: pulumi.decodeOptional(
        map['routingPreference'],
        pulumi.decodeString,
      ),
      storageAccountArmId: pulumi.decodeOptional(
        map['storageAccountArmId'],
        pulumi.decodeString,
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
      zoneRedundancyPreference: pulumi.decodeOptional(
        map['zoneRedundancyPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
