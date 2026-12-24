// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_domain_configuration_response.dart';
import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getConnectedEnvironment.
class const GetConnectedEnvironmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Custom domain configuration for the environment
  final CustomDomainConfigurationResponse? customDomainConfiguration,

  /// Application Insights connection string used by Dapr to export Service to Service communication telemetry
  final String? daprAIConnectionString,

  /// Default Domain Name for the cluster
  final String? defaultDomain,

  /// Any errors that occurred during deployment or deployment validation
  final String? deploymentErrors,

  /// The complex type of the extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// Provisioning state of the Kubernetes Environment.
  final String? provisioningState,

  /// Static IP of the connectedEnvironment
  final String? staticIp,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customDomainConfiguration': ?customDomainConfiguration?.toMap(),
      'daprAIConnectionString': ?daprAIConnectionString,
      'defaultDomain': ?defaultDomain,
      'deploymentErrors': ?deploymentErrors,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'staticIp': ?staticIp,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customDomainConfiguration: pulumi.decodeNullableObject(
        map['customDomainConfiguration'],
        CustomDomainConfigurationResponse.fromMap,
      ),
      daprAIConnectionString: pulumi.decodeOptional(
        map['daprAIConnectionString'],
        pulumi.decodeString,
      ),
      defaultDomain: pulumi.decodeOptional(
        map['defaultDomain'],
        pulumi.decodeString,
      ),
      deploymentErrors: pulumi.decodeOptional(
        map['deploymentErrors'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      staticIp: pulumi.decodeOptional(map['staticIp'], pulumi.decodeString),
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
