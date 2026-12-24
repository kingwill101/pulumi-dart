// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigateway_api_config_file_apigateway_v1beta.dart';
import 'apigateway_api_config_grpc_service_definition_apigateway_v1beta.dart';
import 'apigateway_api_config_open_api_document_apigateway_v1beta.dart';
import 'apigateway_gateway_config.dart';

/// {@template pulumi_apigateway_v1beta_config_apigateway_v1beta_args_doc}
/// The set of arguments for Config.
/// {@endtemplate}
/// {@macro pulumi_apigateway_v1beta_config_apigateway_v1beta_args_doc}
class const ConfigApigatewayV1betaArgs({
  /// Required. Identifier to assign to the API Config. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> apiConfigId,
  required final pulumi.Input<String> apiId,

  /// Optional. Display name.
  final pulumi.Input<String?>? displayName,

  /// Immutable. Gateway specific configuration.
  final pulumi.Input<ApigatewayGatewayConfig?>? gatewayConfig,

  /// Immutable. The Google Cloud IAM Service Account that Gateways serving this config should use to authenticate to other services. This may either be the Service Account's email (`{ACCOUNT_ID}@{PROJECT}.iam.gserviceaccount.com`) or its full resource name (`projects/{PROJECT}/accounts/{UNIQUE_ID}`). This is most often used when the service is a GCP resource such as a Cloud Run Service or an IAP-secured service.
  final pulumi.Input<String?>? gatewayServiceAccount,

  /// Optional. gRPC service definition files. If specified, openapi_documents must not be included.
  final pulumi.Input<
    List<ApigatewayApiConfigGrpcServiceDefinitionApigatewayV1beta>?
  >?
  grpcServices,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. Service Configuration files. At least one must be included when using gRPC service definitions. See https://cloud.google.com/endpoints/docs/grpc/grpc-service-config#service_configuration_overview for the expected file contents. If multiple files are specified, the files are merged with the following rules: * All singular scalar fields are merged using "last one wins" semantics in the order of the files uploaded. * Repeated fields are concatenated. * Singular embedded messages are merged using these rules for nested fields.
  final pulumi.Input<List<ApigatewayApiConfigFileApigatewayV1beta>?>?
  managedServiceConfigs,

  /// Optional. OpenAPI specification documents. If specified, grpc_services and managed_service_configs must not be included.
  final pulumi.Input<List<ApigatewayApiConfigOpenApiDocumentApigatewayV1beta>?>?
  openapiDocuments,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiConfigId': apiConfigId,
      'apiId': apiId,
      'displayName': ?displayName,
      'gatewayConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ApigatewayGatewayConfig,
            Map<String, dynamic>
          >(gatewayConfig, (value) => value.toMap()),
      'gatewayServiceAccount': ?gatewayServiceAccount,
      'grpcServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApigatewayApiConfigGrpcServiceDefinitionApigatewayV1beta>,
            List<Map<String, dynamic>>
          >(
            grpcServices,
            (value) =>
                pulumi.Input.encodeList<
                  ApigatewayApiConfigGrpcServiceDefinitionApigatewayV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'managedServiceConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApigatewayApiConfigFileApigatewayV1beta>,
            List<Map<String, dynamic>>
          >(
            managedServiceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApigatewayApiConfigFileApigatewayV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openapiDocuments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApigatewayApiConfigOpenApiDocumentApigatewayV1beta>,
            List<Map<String, dynamic>>
          >(
            openapiDocuments,
            (value) =>
                pulumi.Input.encodeList<
                  ApigatewayApiConfigOpenApiDocumentApigatewayV1beta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiConfigId: pulumi.decodeInput(map['apiConfigId'], pulumi.decodeString),
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      gatewayConfig: pulumi.decodeOptionalObjectInput(
        map['gatewayConfig'],
        ApigatewayGatewayConfig.fromMap,
      ),
      gatewayServiceAccount: pulumi.decodeOptionalInput(
        map['gatewayServiceAccount'],
        pulumi.decodeString,
      ),
      grpcServices: pulumi.decodeOptionalInput(
        map['grpcServices'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigGrpcServiceDefinitionApigatewayV1beta.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedServiceConfigs: pulumi.decodeOptionalInput(
        map['managedServiceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigFileApigatewayV1beta.fromMap,
        ),
      ),
      openapiDocuments: pulumi.decodeOptionalInput(
        map['openapiDocuments'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigOpenApiDocumentApigatewayV1beta.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
