// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_configuration_properties_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getCommunityTraining.
class const GetCommunityTrainingResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// To indicate whether the Community Training instance has Disaster Recovery enabled
  final bool? disasterRecoveryEnabled,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The identity configuration of the Community Training resource
  final IdentityConfigurationPropertiesResponse? identityConfiguration,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The email address of the portal admin
  final String? portalAdminEmailAddress,

  /// The portal name (website name) of the Community Training instance
  final String? portalName,

  /// The email address of the portal owner. Will be used as the primary contact
  final String? portalOwnerEmailAddress,

  /// The organization name of the portal owner
  final String? portalOwnerOrganizationName,

  /// The status of the last operation.
  final String? provisioningState,

  /// The SKU (Stock Keeping Unit) assigned to this resource.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// To indicate whether the Community Training instance has Zone Redundancy enabled
  final bool? zoneRedundancyEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'disasterRecoveryEnabled': ?disasterRecoveryEnabled,
      'id': ?id,
      'identityConfiguration': ?identityConfiguration?.toMap(),
      'location': ?location,
      'name': ?name,
      'portalAdminEmailAddress': ?portalAdminEmailAddress,
      'portalName': ?portalName,
      'portalOwnerEmailAddress': ?portalOwnerEmailAddress,
      'portalOwnerOrganizationName': ?portalOwnerOrganizationName,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'zoneRedundancyEnabled': ?zoneRedundancyEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      disasterRecoveryEnabled: pulumi.decodeOptional(
        map['disasterRecoveryEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identityConfiguration: pulumi.decodeNullableObject(
        map['identityConfiguration'],
        IdentityConfigurationPropertiesResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      portalAdminEmailAddress: pulumi.decodeOptional(
        map['portalAdminEmailAddress'],
        pulumi.decodeString,
      ),
      portalName: pulumi.decodeOptional(map['portalName'], pulumi.decodeString),
      portalOwnerEmailAddress: pulumi.decodeOptional(
        map['portalOwnerEmailAddress'],
        pulumi.decodeString,
      ),
      portalOwnerOrganizationName: pulumi.decodeOptional(
        map['portalOwnerOrganizationName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      zoneRedundancyEnabled: pulumi.decodeOptional(
        map['zoneRedundancyEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
