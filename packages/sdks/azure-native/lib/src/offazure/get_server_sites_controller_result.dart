// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'site_agent_properties_response.dart';
import 'site_spn_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getServerSitesController.
class const GetServerSitesControllerResult({
  /// Gets or sets the on-premises agent details.
  final SiteAgentPropertiesResponse? agentDetails,

  /// Gets or sets the Appliance Name.
  final String? applianceName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the ARM ID of migration hub solution for SDS.
  final String? discoverySolutionId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Gets the Master Site this site is linked to.
  final String? masterSiteId,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Gets the service endpoint.
  final String? serviceEndpoint,

  /// Gets or sets the service principal identity details used by agent for
  /// communication
  /// to the service.
  final SiteSpnPropertiesResponse? servicePrincipalIdentityDetails,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentDetails': ?agentDetails?.toMap(),
      'applianceName': ?applianceName,
      'azureApiVersion': ?azureApiVersion,
      'discoverySolutionId': ?discoverySolutionId,
      'id': ?id,
      'location': ?location,
      'masterSiteId': ?masterSiteId,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'serviceEndpoint': ?serviceEndpoint,
      'servicePrincipalIdentityDetails': ?servicePrincipalIdentityDetails
          ?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentDetails: pulumi.decodeNullableObject(
        map['agentDetails'],
        SiteAgentPropertiesResponse.fromMap,
      ),
      applianceName: pulumi.decodeOptional(
        map['applianceName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      discoverySolutionId: pulumi.decodeOptional(
        map['discoverySolutionId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      masterSiteId: pulumi.decodeOptional(
        map['masterSiteId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeOptional(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      servicePrincipalIdentityDetails: pulumi.decodeNullableObject(
        map['servicePrincipalIdentityDetails'],
        SiteSpnPropertiesResponse.fromMap,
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
    );
  }
}
