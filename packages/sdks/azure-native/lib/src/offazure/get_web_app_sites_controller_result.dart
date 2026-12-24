// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_appliance_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getWebAppSitesController.
class const GetWebAppSitesControllerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the discovery scenario.
  final String? discoveryScenario,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// provisioning state enum
  final String? provisioningState,

  /// Gets the service endpoint.
  final String? serviceEndpoint,

  /// Gets or sets the appliance details used by service to communicate
  ///
  /// to the appliance.
  final List<SiteAppliancePropertiesResponse>?
  siteAppliancePropertiesCollection,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'discoveryScenario': ?discoveryScenario,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceEndpoint': ?serviceEndpoint,
      'siteAppliancePropertiesCollection':
          ?switch (siteAppliancePropertiesCollection) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                SiteAppliancePropertiesResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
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
      discoveryScenario: pulumi.decodeOptional(
        map['discoveryScenario'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeOptional(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      siteAppliancePropertiesCollection: pulumi.decodeOptional(
        map['siteAppliancePropertiesCollection'],
        (value) => pulumi.decodeObjectList(
          value,
          SiteAppliancePropertiesResponse.fromMap,
        ),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
