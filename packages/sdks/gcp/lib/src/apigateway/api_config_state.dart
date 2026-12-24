// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_config_gateway_config.dart';
import 'api_config_grpc_service.dart';
import 'api_config_managed_service_config.dart';
import 'api_config_openapi_document.dart';

/// Input properties used for looking up and filtering ApiConfig resources.
class const ApiConfigState({
  /// The API to attach the config to.
  final pulumi.Input<String?>? api,

  /// Identifier to assign to the API Config. Must be unique within scope of the parent resource(api).
  final pulumi.Input<String?>? apiConfigId,

  /// Creates a unique name beginning with the
  /// specified prefix. If this and apiConfigId are unspecified, a random value is chosen for the name.
  final pulumi.Input<String?>? apiConfigIdPrefix,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// A user-visible name for the API.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Immutable. Gateway specific configuration.
  /// If not specified, backend authentication will be set to use OIDC authentication using the default compute service account
  /// Structure is documented below.
  final pulumi.Input<ApiConfigGatewayConfig?>? gatewayConfig,

  /// gRPC service definition files. If specified, openapiDocuments must not be included.
  /// Structure is documented below.
  final pulumi.Input<List<ApiConfigGrpcService>?>? grpcServices,

  /// Resource labels to represent user-provided metadata.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Optional. Service Configuration files. At least one must be included when using gRPC service definitions. See https://cloud.google.com/endpoints/docs/grpc/grpc-service-config#service_configuration_overview for the expected file contents.
  /// If multiple files are specified, the files are merged with the following rules: * All singular scalar fields are merged using "last one wins" semantics in the order of the files uploaded. * Repeated fields are concatenated. * Singular embedded messages are merged using these rules for nested fields.
  /// Structure is documented below.
  final pulumi.Input<List<ApiConfigManagedServiceConfig>?>?
  managedServiceConfigs,

  /// The resource name of the API Config.
  final pulumi.Input<String?>? name,

  /// OpenAPI specification documents. If specified, grpcServices and managedServiceConfigs must not be included.
  /// Structure is documented below.
  final pulumi.Input<List<ApiConfigOpenapiDocument>?>? openapiDocuments,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The ID of the associated Service Config (https://cloud.google.com/service-infrastructure/docs/glossary#config).
  final pulumi.Input<String?>? serviceConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': ?api,
      'apiConfigId': ?apiConfigId,
      'apiConfigIdPrefix': ?apiConfigIdPrefix,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'gatewayConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ApiConfigGatewayConfig,
            Map<String, dynamic>
          >(gatewayConfig, (value) => value.toMap()),
      'grpcServices':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiConfigGrpcService>,
            List<Map<String, dynamic>>
          >(
            grpcServices,
            (value) =>
                pulumi.Input.encodeList<
                  ApiConfigGrpcService,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'managedServiceConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiConfigManagedServiceConfig>,
            List<Map<String, dynamic>>
          >(
            managedServiceConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ApiConfigManagedServiceConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'openapiDocuments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApiConfigOpenapiDocument>,
            List<Map<String, dynamic>>
          >(
            openapiDocuments,
            (value) =>
                pulumi.Input.encodeList<
                  ApiConfigOpenapiDocument,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'serviceConfigId': ?serviceConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeOptionalInput(map['api'], pulumi.decodeString),
      apiConfigId: pulumi.decodeOptionalInput(
        map['apiConfigId'],
        pulumi.decodeString,
      ),
      apiConfigIdPrefix: pulumi.decodeOptionalInput(
        map['apiConfigIdPrefix'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gatewayConfig: pulumi.decodeOptionalObjectInput(
        map['gatewayConfig'],
        ApiConfigGatewayConfig.fromMap,
      ),
      grpcServices: pulumi.decodeOptionalInput(
        map['grpcServices'],
        (value) => pulumi.decodeObjectList(value, ApiConfigGrpcService.fromMap),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      managedServiceConfigs: pulumi.decodeOptionalInput(
        map['managedServiceConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ApiConfigManagedServiceConfig.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      openapiDocuments: pulumi.decodeOptionalInput(
        map['openapiDocuments'],
        (value) =>
            pulumi.decodeObjectList(value, ApiConfigOpenapiDocument.fromMap),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceConfigId: pulumi.decodeOptionalInput(
        map['serviceConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
