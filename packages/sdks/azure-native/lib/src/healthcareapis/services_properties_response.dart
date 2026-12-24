// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';
import 'service_access_policy_entry_response.dart';
import 'service_acr_configuration_info_response.dart';
import 'service_authentication_configuration_info_response.dart';
import 'service_cors_configuration_info_response.dart';
import 'service_cosmos_db_configuration_info_response.dart';
import 'service_export_configuration_info_response.dart';
import 'service_import_configuration_info_response.dart';

/// The properties of a service instance.
class const ServicesPropertiesResponse({
  /// The access policies of the service instance.
  final pulumi.Input<List<ServiceAccessPolicyEntryResponse>?>? accessPolicies,

  /// The azure container registry settings used for convert data operation of the service instance.
  final pulumi.Input<ServiceAcrConfigurationInfoResponse?>? acrConfiguration,

  /// The authentication configuration for the service instance.
  final pulumi.Input<ServiceAuthenticationConfigurationInfoResponse?>?
  authenticationConfiguration,

  /// The settings for the CORS configuration of the service instance.
  final pulumi.Input<ServiceCorsConfigurationInfoResponse?>? corsConfiguration,

  /// The settings for the Cosmos DB database backing the service.
  final pulumi.Input<ServiceCosmosDbConfigurationInfoResponse?>?
  cosmosDbConfiguration,

  /// The settings for the export operation of the service instance.
  final pulumi.Input<ServiceExportConfigurationInfoResponse?>?
  exportConfiguration,

  /// The settings for the import operation of the service instance.
  final pulumi.Input<ServiceImportConfigurationInfoResponse?>?
  importConfiguration,

  /// The list of private endpoint connections that are set up for this resource.
  final pulumi.Input<List<PrivateEndpointConnectionResponse>?>?
  privateEndpointConnections,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,

  /// Control permission for data plane traffic coming from public networks while private endpoint is enabled.
  final pulumi.Input<String?>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceAccessPolicyEntryResponse>,
            List<Map<String, dynamic>>
          >(
            accessPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceAccessPolicyEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'acrConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAcrConfigurationInfoResponse,
            Map<String, dynamic>
          >(acrConfiguration, (value) => value.toMap()),
      'authenticationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAuthenticationConfigurationInfoResponse,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'corsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceCorsConfigurationInfoResponse,
            Map<String, dynamic>
          >(corsConfiguration, (value) => value.toMap()),
      'cosmosDbConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceCosmosDbConfigurationInfoResponse,
            Map<String, dynamic>
          >(cosmosDbConfiguration, (value) => value.toMap()),
      'exportConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceExportConfigurationInfoResponse,
            Map<String, dynamic>
          >(exportConfiguration, (value) => value.toMap()),
      'importConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceImportConfigurationInfoResponse,
            Map<String, dynamic>
          >(importConfiguration, (value) => value.toMap()),
      'privateEndpointConnections':
          ?pulumi.Input.mapOptionalInputValue<
            List<PrivateEndpointConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptionalInput(
        map['accessPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceAccessPolicyEntryResponse.fromMap,
        ),
      ),
      acrConfiguration: pulumi.decodeOptionalObjectInput(
        map['acrConfiguration'],
        ServiceAcrConfigurationInfoResponse.fromMap,
      ),
      authenticationConfiguration: pulumi.decodeOptionalObjectInput(
        map['authenticationConfiguration'],
        ServiceAuthenticationConfigurationInfoResponse.fromMap,
      ),
      corsConfiguration: pulumi.decodeOptionalObjectInput(
        map['corsConfiguration'],
        ServiceCorsConfigurationInfoResponse.fromMap,
      ),
      cosmosDbConfiguration: pulumi.decodeOptionalObjectInput(
        map['cosmosDbConfiguration'],
        ServiceCosmosDbConfigurationInfoResponse.fromMap,
      ),
      exportConfiguration: pulumi.decodeOptionalObjectInput(
        map['exportConfiguration'],
        ServiceExportConfigurationInfoResponse.fromMap,
      ),
      importConfiguration: pulumi.decodeOptionalObjectInput(
        map['importConfiguration'],
        ServiceImportConfigurationInfoResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptionalInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
