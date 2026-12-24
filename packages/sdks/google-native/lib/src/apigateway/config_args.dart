// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apigateway_api_config_file.dart';
import 'apigateway_api_config_grpc_service_definition.dart';
import 'apigateway_api_config_open_api_document.dart';

/// {@template pulumi_apigateway_v1_config_args_doc}
/// The set of arguments for Config.
/// {@endtemplate}
/// {@macro pulumi_apigateway_v1_config_args_doc}
class const ConfigArgs({
  /// Required. Identifier to assign to the API Config. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> apiConfigId,
  required final pulumi.Input<String> apiId,

  /// Optional. Display name.
  final pulumi.Input<String?>? displayName,

  /// Immutable. The Google Cloud IAM Service Account that Gateways serving this config should use to authenticate to other services. This may either be the Service Account's email (`{ACCOUNT_ID}@{PROJECT}.iam.gserviceaccount.com`) or its full resource name (`projects/{PROJECT}/accounts/{UNIQUE_ID}`). This is most often used when the service is a GCP resource such as a Cloud Run Service or an IAP-secured service.
  final pulumi.Input<String?>? gatewayServiceAccount,

  /// Optional. gRPC service definition files. If specified, openapi_documents must not be included.
  final pulumi.Input<List<ApigatewayApiConfigGrpcServiceDefinition>?>?
  grpcServices,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. Service Configuration files. At least one must be included when using gRPC service definitions. See https://cloud.google.com/endpoints/docs/grpc/grpc-service-config#service_configuration_overview for the expected file contents. If multiple files are specified, the files are merged with the following rules: * All singular scalar fields are merged using "last one wins" semantics in the order of the files uploaded. * Repeated fields are concatenated. * Singular embedded messages are merged using these rules for nested fields.
  final pulumi.Input<List<ApigatewayApiConfigFile>?>? managedServiceConfigs,

  /// Optional. OpenAPI specification documents. If specified, grpc_services and managed_service_configs must not be included.
  final pulumi.Input<List<ApigatewayApiConfigOpenApiDocument>?>?
  openapiDocuments,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiConfigId': apiConfigId,
      'apiId': apiId,
      'displayName': ?displayName,
      'gatewayServiceAccount': ?gatewayServiceAccount,
      'grpcServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApigatewayApiConfigGrpcServiceDefinition>,
            List<Map<String, dynamic>>
          >(
            grpcServices,
            (value) =>
                pulumi.Input.encodeList<
                  ApigatewayApiConfigGrpcServiceDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'location': ?location,
      'managedServiceConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApigatewayApiConfigFile>,
            List<Map<String, dynamic>>
          >(
            managedServiceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApigatewayApiConfigFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'openapiDocuments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApigatewayApiConfigOpenApiDocument>,
            List<Map<String, dynamic>>
          >(
            openapiDocuments,
            (value) =>
                pulumi.Input.encodeList<
                  ApigatewayApiConfigOpenApiDocument,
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
      gatewayServiceAccount: pulumi.decodeOptionalInput(
        map['gatewayServiceAccount'],
        pulumi.decodeString,
      ),
      grpcServices: pulumi.decodeOptionalInput(
        map['grpcServices'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigGrpcServiceDefinition.fromMap,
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
        (value) =>
            pulumi.decodeObjectList(value, ApigatewayApiConfigFile.fromMap),
      ),
      openapiDocuments: pulumi.decodeOptionalInput(
        map['openapiDocuments'],
        (value) => pulumi.decodeObjectList(
          value,
          ApigatewayApiConfigOpenApiDocument.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
