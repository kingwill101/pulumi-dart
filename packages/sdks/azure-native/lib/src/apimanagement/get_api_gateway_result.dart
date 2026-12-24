// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_management_gateway_sku_properties_response.dart';
import 'backend_configuration_response.dart';
import 'frontend_configuration_response.dart';
import 'gateway_configuration_api_response.dart';
import 'system_data_response.dart';

/// Result data returned by getApiGateway.
class const GetApiGatewayResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Information regarding how the gateway should integrate with backend systems.
  final BackendConfigurationResponse? backend,

  /// Information regarding the Configuration API of the API Management gateway. This is only applicable for API gateway with Standard SKU.
  final GatewayConfigurationApiResponse? configurationApi,

  /// Creation UTC date of the API Management gateway.The date conforms to the following format: `yyyy-MM-ddTHH:mm:ssZ` as specified by the ISO 8601 standard.
  final String? createdAtUtc,

  /// ETag of the resource.
  final String? etag,

  /// Information regarding how the gateway should be exposed.
  final FrontendConfigurationResponse? frontend,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The current provisioning state of the API Management gateway which can be one of the following: Created/Activating/Succeeded/Updating/Failed/Stopped/Terminating/TerminationFailed/Deleted.
  final String? provisioningState,

  /// SKU properties of the API Management gateway.
  final ApiManagementGatewaySkuPropertiesResponse? sku,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The provisioning state of the API Management gateway, which is targeted by the long running operation started on the gateway.
  final String? targetProvisioningState,

  /// Resource type for API Management resource is set to Microsoft.ApiManagement.
  final String? type,

  /// The type of VPN in which API Management gateway needs to be configured in.
  final String? virtualNetworkType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backend': ?backend?.toMap(),
      'configurationApi': ?configurationApi?.toMap(),
      'createdAtUtc': ?createdAtUtc,
      'etag': ?etag,
      'frontend': ?frontend?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetProvisioningState': ?targetProvisioningState,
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
      backend: pulumi.decodeNullableObject(
        map['backend'],
        BackendConfigurationResponse.fromMap,
      ),
      configurationApi: pulumi.decodeNullableObject(
        map['configurationApi'],
        GatewayConfigurationApiResponse.fromMap,
      ),
      createdAtUtc: pulumi.decodeOptional(
        map['createdAtUtc'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      frontend: pulumi.decodeNullableObject(
        map['frontend'],
        FrontendConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        ApiManagementGatewaySkuPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetProvisioningState: pulumi.decodeOptional(
        map['targetProvisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkType: pulumi.decodeOptional(
        map['virtualNetworkType'],
        pulumi.decodeString,
      ),
    );
  }
}
