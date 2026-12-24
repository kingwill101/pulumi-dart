// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_response.dart';
import 'authentication_response.dart';
import 'backend_response.dart';
import 'billing_response.dart';
import 'context_response.dart';
import 'control_response.dart';
import 'custom_error_response.dart';
import 'documentation_response.dart';
import 'endpoint_response.dart';
import 'enum_response.dart';
import 'http_response.dart';
import 'log_descriptor_response.dart';
import 'logging_response.dart';
import 'metric_descriptor_response.dart';
import 'monitored_resource_descriptor_response.dart';
import 'monitoring_response.dart';
import 'publishing_response.dart';
import 'quota_response.dart';
import 'source_info_response.dart';
import 'system_parameters_response.dart';
import 'type_response.dart';
import 'usage_response.dart';

/// Result data returned by getConfig.
class const GetConfigResult({
  /// A list of API interfaces exported by this service. Only the `name` field of the google.protobuf.Api needs to be provided by the configuration author, as the remaining fields will be derived from the IDL during the normalization process. It is an error to specify an API interface here which cannot be resolved against the associated IDL files.
  final List<ApiResponse>? apis,

  /// Auth configuration.
  final AuthenticationResponse? authentication,

  /// API backend configuration.
  final BackendResponse? backend,

  /// Billing configuration.
  final BillingResponse? billing,

  /// Obsolete. Do not use. This field has no semantic meaning. The service config compiler always sets this field to `3`.
  final int? configVersion,

  /// Context configuration.
  final ContextResponse? context,

  /// Configuration for the service control plane.
  final ControlResponse? control,

  /// Custom error configuration.
  final CustomErrorResponse? customError,

  /// Additional API documentation.
  final DocumentationResponse? documentation,

  /// Configuration for network endpoints. If this is empty, then an endpoint with the same name as the service is automatically generated to service all defined APIs.
  final List<EndpointResponse>? endpoints,

  /// A list of all enum types included in this API service. Enums referenced directly or indirectly by the `apis` are automatically included. Enums which are not referenced but shall be included should be listed here by name by the configuration author. Example: enums: - name: google.someapi.v1.SomeEnum
  final List<EnumResponse>? enums,

  /// HTTP configuration.
  final HttpResponse? http,

  /// Logging configuration.
  final LoggingResponse? logging,

  /// Defines the logs used by this service.
  final List<LogDescriptorResponse>? logs,

  /// Defines the metrics used by this service.
  final List<MetricDescriptorResponse>? metrics,

  /// Defines the monitored resources used by this service. This is required by the Service.monitoring and Service.logging configurations.
  final List<MonitoredResourceDescriptorResponse>? monitoredResources,

  /// Monitoring configuration.
  final MonitoringResponse? monitoring,

  /// The service name, which is a DNS-like logical identifier for the service, such as `calendar.googleapis.com`. The service name typically goes through DNS verification to make sure the owner of the service also owns the DNS name.
  final String? name,

  /// The Google project that owns this service.
  final String? producerProjectId,

  /// Settings for [Google Cloud Client libraries](https://cloud.google.com/apis/docs/cloud-client-libraries) generated from APIs defined as protocol buffers.
  final PublishingResponse? publishing,

  /// Quota configuration.
  final QuotaResponse? quota,

  /// The source information for this configuration if available.
  final SourceInfoResponse? sourceInfo,

  /// System parameter configuration.
  final SystemParametersResponse? systemParameters,

  /// A list of all proto message types included in this API service. It serves similar purpose as [google.api.Service.types], except that these types are not needed by user-defined APIs. Therefore, they will not show up in the generated discovery doc. This field should only be used to define system APIs in ESF.
  final List<TypeResponse>? systemTypes,

  /// The product title for this service, it is the name displayed in Google Cloud Console.
  final String? title,

  /// A list of all proto message types included in this API service. Types referenced directly or indirectly by the `apis` are automatically included. Messages which are not referenced but shall be included, such as types used by the `google.protobuf.Any` type, should be listed here by name by the configuration author. Example: types: - name: google.protobuf.Int32
  final List<TypeResponse>? types,

  /// Configuration controlling usage of this service.
  final UsageResponse? usage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apis': ?switch (apis) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ApiResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'authentication': ?authentication?.toMap(),
      'backend': ?backend?.toMap(),
      'billing': ?billing?.toMap(),
      'configVersion': ?configVersion,
      'context': ?context?.toMap(),
      'control': ?control?.toMap(),
      'customError': ?customError?.toMap(),
      'documentation': ?documentation?.toMap(),
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EndpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'enums': ?switch (enums) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<EnumResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'http': ?http?.toMap(),
      'logging': ?logging?.toMap(),
      'logs': ?switch (logs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<LogDescriptorResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'metrics': ?switch (metrics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MetricDescriptorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'monitoredResources': ?switch (monitoredResources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MonitoredResourceDescriptorResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'monitoring': ?monitoring?.toMap(),
      'name': ?name,
      'producerProjectId': ?producerProjectId,
      'publishing': ?publishing?.toMap(),
      'quota': ?quota?.toMap(),
      'sourceInfo': ?sourceInfo?.toMap(),
      'systemParameters': ?systemParameters?.toMap(),
      'systemTypes': ?switch (systemTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TypeResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'title': ?title,
      'types': ?switch (types) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<TypeResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'usage': ?usage?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apis: pulumi.decodeOptional(
        map['apis'],
        (value) => pulumi.decodeObjectList(value, ApiResponse.fromMap),
      ),
      authentication: pulumi.decodeNullableObject(
        map['authentication'],
        AuthenticationResponse.fromMap,
      ),
      backend: pulumi.decodeNullableObject(
        map['backend'],
        BackendResponse.fromMap,
      ),
      billing: pulumi.decodeNullableObject(
        map['billing'],
        BillingResponse.fromMap,
      ),
      configVersion: pulumi.decodeOptional(
        map['configVersion'],
        pulumi.decodeInt,
      ),
      context: pulumi.decodeNullableObject(
        map['context'],
        ContextResponse.fromMap,
      ),
      control: pulumi.decodeNullableObject(
        map['control'],
        ControlResponse.fromMap,
      ),
      customError: pulumi.decodeNullableObject(
        map['customError'],
        CustomErrorResponse.fromMap,
      ),
      documentation: pulumi.decodeNullableObject(
        map['documentation'],
        DocumentationResponse.fromMap,
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, EndpointResponse.fromMap),
      ),
      enums: pulumi.decodeOptional(
        map['enums'],
        (value) => pulumi.decodeObjectList(value, EnumResponse.fromMap),
      ),
      http: pulumi.decodeNullableObject(map['http'], HttpResponse.fromMap),
      logging: pulumi.decodeNullableObject(
        map['logging'],
        LoggingResponse.fromMap,
      ),
      logs: pulumi.decodeOptional(
        map['logs'],
        (value) =>
            pulumi.decodeObjectList(value, LogDescriptorResponse.fromMap),
      ),
      metrics: pulumi.decodeOptional(
        map['metrics'],
        (value) =>
            pulumi.decodeObjectList(value, MetricDescriptorResponse.fromMap),
      ),
      monitoredResources: pulumi.decodeOptional(
        map['monitoredResources'],
        (value) => pulumi.decodeObjectList(
          value,
          MonitoredResourceDescriptorResponse.fromMap,
        ),
      ),
      monitoring: pulumi.decodeNullableObject(
        map['monitoring'],
        MonitoringResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      producerProjectId: pulumi.decodeOptional(
        map['producerProjectId'],
        pulumi.decodeString,
      ),
      publishing: pulumi.decodeNullableObject(
        map['publishing'],
        PublishingResponse.fromMap,
      ),
      quota: pulumi.decodeNullableObject(map['quota'], QuotaResponse.fromMap),
      sourceInfo: pulumi.decodeNullableObject(
        map['sourceInfo'],
        SourceInfoResponse.fromMap,
      ),
      systemParameters: pulumi.decodeNullableObject(
        map['systemParameters'],
        SystemParametersResponse.fromMap,
      ),
      systemTypes: pulumi.decodeOptional(
        map['systemTypes'],
        (value) => pulumi.decodeObjectList(value, TypeResponse.fromMap),
      ),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
      types: pulumi.decodeOptional(
        map['types'],
        (value) => pulumi.decodeObjectList(value, TypeResponse.fromMap),
      ),
      usage: pulumi.decodeNullableObject(map['usage'], UsageResponse.fromMap),
    );
  }
}
