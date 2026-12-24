// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigateway_api_config_file_response_apigateway_v1beta.dart';
import 'apigateway_api_config_grpc_service_definition_response_apigateway_v1beta.dart';
import 'apigateway_api_config_open_api_document_response_apigateway_v1beta.dart';
import 'apigateway_gateway_config_response.dart';

/// Result data returned by getConfig.
class const GetConfigApigatewayV1betaResult({
  /// Created time.
  final String? createTime,

  /// Optional. Display name.
  final String? displayName,

  /// Immutable. Gateway specific configuration.
  final ApigatewayGatewayConfigResponse? gatewayConfig,

  /// Immutable. The Google Cloud IAM Service Account that Gateways serving this config should use to authenticate to other services. This may either be the Service Account's email (`{ACCOUNT_ID}@{PROJECT}.iam.gserviceaccount.com`) or its full resource name (`projects/{PROJECT}/accounts/{UNIQUE_ID}`). This is most often used when the service is a GCP resource such as a Cloud Run Service or an IAP-secured service.
  final String? gatewayServiceAccount,

  /// Optional. gRPC service definition files. If specified, openapi_documents must not be included.
  final List<ApigatewayApiConfigGrpcServiceDefinitionResponseApigatewayV1beta>?
  grpcServices,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final Map<String, String>? labels,

  /// Optional. Service Configuration files. At least one must be included when using gRPC service definitions. See https://cloud.google.com/endpoints/docs/grpc/grpc-service-config#service_configuration_overview for the expected file contents. If multiple files are specified, the files are merged with the following rules: * All singular scalar fields are merged using "last one wins" semantics in the order of the files uploaded. * Repeated fields are concatenated. * Singular embedded messages are merged using these rules for nested fields.
  final List<ApigatewayApiConfigFileResponseApigatewayV1beta>?
  managedServiceConfigs,

  /// Resource name of the API Config. Format: projects/{project}/locations/global/apis/{api}/configs/{api_config}
  final String? name,

  /// Optional. OpenAPI specification documents. If specified, grpc_services and managed_service_configs must not be included.
  final List<ApigatewayApiConfigOpenApiDocumentResponseApigatewayV1beta>?
  openapiDocuments,

  /// The ID of the associated Service Config ( https://cloud.google.com/service-infrastructure/docs/glossary#config).
  final String? serviceConfigId,

  /// State of the API Config.
  final String? state,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'displayName': ?displayName,
      'gatewayConfig': ?gatewayConfig?.toMap(),
      'gatewayServiceAccount': ?gatewayServiceAccount,
      'grpcServices': ?switch (grpcServices) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApigatewayApiConfigGrpcServiceDefinitionResponseApigatewayV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'labels': ?labels,
      'managedServiceConfigs': ?switch (managedServiceConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApigatewayApiConfigFileResponseApigatewayV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'openapiDocuments': ?switch (openapiDocuments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ApigatewayApiConfigOpenApiDocumentResponseApigatewayV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serviceConfigId': ?serviceConfigId,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      gatewayConfig: pulumi.decodeNullableObject(
        map['gatewayConfig'],
        ApigatewayGatewayConfigResponse.fromMap,
      ),
      gatewayServiceAccount: pulumi.decodeOptional(
        map['gatewayServiceAccount'],
        pulumi.decodeString,
      ),
      grpcServices: pulumi.decodeOptional(
        map['grpcServices'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigGrpcServiceDefinitionResponseApigatewayV1beta
              .fromMap,
        ),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      managedServiceConfigs: pulumi.decodeOptional(
        map['managedServiceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigFileResponseApigatewayV1beta.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      openapiDocuments: pulumi.decodeOptional(
        map['openapiDocuments'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigOpenApiDocumentResponseApigatewayV1beta.fromMap,
        ),
      ),
      serviceConfigId: pulumi.decodeOptional(
        map['serviceConfigId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
