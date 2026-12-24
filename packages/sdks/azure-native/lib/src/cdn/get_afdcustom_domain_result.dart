// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'afddomain_https_parameters_response.dart';
import 'domain_validation_properties_response.dart';
import 'resource_reference_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAFDCustomDomain.
class const GetAFDCustomDomainResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Resource reference to the Azure DNS zone
  final ResourceReferenceResponse? azureDnsZone,
  final String? deploymentStatus,

  /// Provisioning substate shows the progress of custom HTTPS enabling/disabling process step by step. DCV stands for DomainControlValidation.
  final String? domainValidationState,

  /// Key-Value pair representing migration properties for domains.
  final Map<String, String>? extendedProperties,

  /// The host name of the domain. Must be a domain name.
  final String? hostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Resource reference to the Azure resource where custom domain ownership was prevalidated
  final ResourceReferenceResponse? preValidatedCustomDomainResourceId,

  /// The name of the profile which holds the domain.
  final String? profileName,

  /// Provisioning status
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The configuration specifying how to enable HTTPS for the domain - using AzureFrontDoor managed certificate or user's own certificate. If not specified, enabling ssl uses AzureFrontDoor managed certificate by default.
  final AFDDomainHttpsParametersResponse? tlsSettings,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Values the customer needs to validate domain ownership
  final DomainValidationPropertiesResponse? validationProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureDnsZone': ?azureDnsZone?.toMap(),
      'deploymentStatus': ?deploymentStatus,
      'domainValidationState': ?domainValidationState,
      'extendedProperties': ?extendedProperties,
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'preValidatedCustomDomainResourceId': ?preValidatedCustomDomainResourceId
          ?.toMap(),
      'profileName': ?profileName,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tlsSettings': ?tlsSettings?.toMap(),
      'type': ?type,
      'validationProperties': ?validationProperties?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureDnsZone: pulumi.decodeNullableObject(
        map['azureDnsZone'],
        ResourceReferenceResponse.fromMap,
      ),
      deploymentStatus: pulumi.decodeOptional(
        map['deploymentStatus'],
        pulumi.decodeString,
      ),
      domainValidationState: pulumi.decodeOptional(
        map['domainValidationState'],
        pulumi.decodeString,
      ),
      extendedProperties: pulumi.decodeOptional(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      preValidatedCustomDomainResourceId: pulumi.decodeNullableObject(
        map['preValidatedCustomDomainResourceId'],
        ResourceReferenceResponse.fromMap,
      ),
      profileName: pulumi.decodeOptional(
        map['profileName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tlsSettings: pulumi.decodeNullableObject(
        map['tlsSettings'],
        AFDDomainHttpsParametersResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationProperties: pulumi.decodeNullableObject(
        map['validationProperties'],
        DomainValidationPropertiesResponse.fromMap,
      ),
    );
  }
}
