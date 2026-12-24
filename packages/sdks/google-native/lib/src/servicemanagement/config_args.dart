// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api.dart';
import 'authentication.dart';
import 'backend.dart';
import 'billing.dart';
import 'context.dart';
import 'control.dart';
import 'custom_error.dart';
import 'documentation.dart';
import 'endpoint.dart';
import 'enum.dart';
import 'http.dart';
import 'log_descriptor.dart';
import 'logging.dart';
import 'metric_descriptor.dart';
import 'monitored_resource_descriptor.dart';
import 'monitoring.dart';
import 'publishing.dart';
import 'quota.dart';
import 'system_parameters.dart';
import 'type.dart';
import 'usage.dart';

/// {@template pulumi_servicemanagement_v1_config_args_doc}
/// The set of arguments for Config.
/// {@endtemplate}
/// {@macro pulumi_servicemanagement_v1_config_args_doc}
class const ConfigArgs({
  /// A list of API interfaces exported by this service. Only the `name` field of the google.protobuf.Api needs to be provided by the configuration author, as the remaining fields will be derived from the IDL during the normalization process. It is an error to specify an API interface here which cannot be resolved against the associated IDL files.
  final pulumi.Input<List<Api>?>? apis,

  /// Auth configuration.
  final pulumi.Input<Authentication?>? authentication,

  /// API backend configuration.
  final pulumi.Input<Backend?>? backend,

  /// Billing configuration.
  final pulumi.Input<Billing?>? billing,

  /// Obsolete. Do not use. This field has no semantic meaning. The service config compiler always sets this field to `3`.
  final pulumi.Input<int?>? configVersion,

  /// Context configuration.
  final pulumi.Input<Context?>? context,

  /// Configuration for the service control plane.
  final pulumi.Input<Control?>? control,

  /// Custom error configuration.
  final pulumi.Input<CustomError?>? customError,

  /// Additional API documentation.
  final pulumi.Input<Documentation?>? documentation,

  /// Configuration for network endpoints. If this is empty, then an endpoint with the same name as the service is automatically generated to service all defined APIs.
  final pulumi.Input<List<Endpoint>?>? endpoints,

  /// A list of all enum types included in this API service. Enums referenced directly or indirectly by the `apis` are automatically included. Enums which are not referenced but shall be included should be listed here by name by the configuration author. Example: enums: - name: google.someapi.v1.SomeEnum
  final pulumi.Input<List<Enum>?>? enums,

  /// HTTP configuration.
  final pulumi.Input<Http?>? http,

  /// A unique ID for a specific instance of this message, typically assigned by the client for tracking purpose. Must be no longer than 63 characters and only lower case letters, digits, '.', '_' and '-' are allowed. If empty, the server may choose to generate one instead.
  final pulumi.Input<String?>? id,

  /// Logging configuration.
  final pulumi.Input<Logging?>? logging,

  /// Defines the logs used by this service.
  final pulumi.Input<List<LogDescriptor>?>? logs,

  /// Defines the metrics used by this service.
  final pulumi.Input<List<MetricDescriptor>?>? metrics,

  /// Defines the monitored resources used by this service. This is required by the Service.monitoring and Service.logging configurations.
  final pulumi.Input<List<MonitoredResourceDescriptor>?>? monitoredResources,

  /// Monitoring configuration.
  final pulumi.Input<Monitoring?>? monitoring,

  /// The service name, which is a DNS-like logical identifier for the service, such as `calendar.googleapis.com`. The service name typically goes through DNS verification to make sure the owner of the service also owns the DNS name.
  final pulumi.Input<String?>? name,

  /// The Google project that owns this service.
  final pulumi.Input<String?>? producerProjectId,

  /// Settings for [Google Cloud Client libraries](https://cloud.google.com/apis/docs/cloud-client-libraries) generated from APIs defined as protocol buffers.
  final pulumi.Input<Publishing?>? publishing,

  /// Quota configuration.
  final pulumi.Input<Quota?>? quota,
  required final pulumi.Input<String> serviceName,

  /// System parameter configuration.
  final pulumi.Input<SystemParameters?>? systemParameters,

  /// A list of all proto message types included in this API service. It serves similar purpose as [google.api.Service.types], except that these types are not needed by user-defined APIs. Therefore, they will not show up in the generated discovery doc. This field should only be used to define system APIs in ESF.
  final pulumi.Input<List<Type>?>? systemTypes,

  /// The product title for this service, it is the name displayed in Google Cloud Console.
  final pulumi.Input<String?>? title,

  /// A list of all proto message types included in this API service. Types referenced directly or indirectly by the `apis` are automatically included. Messages which are not referenced but shall be included, such as types used by the `google.protobuf.Any` type, should be listed here by name by the configuration author. Example: types: - name: google.protobuf.Int32
  final pulumi.Input<List<Type>?>? types,

  /// Configuration controlling usage of this service.
  final pulumi.Input<Usage?>? usage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apis':
          ?pulumi.Input.mapOptionalInputValue<
            List<Api>,
            List<Map<String, dynamic>>
          >(
            apis,
            (value) => pulumi.Input.encodeList<Api, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            Authentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'backend':
          ?pulumi.Input.mapOptionalInputValue<Backend, Map<String, dynamic>>(
            backend,
            (value) => value.toMap(),
          ),
      'billing':
          ?pulumi.Input.mapOptionalInputValue<Billing, Map<String, dynamic>>(
            billing,
            (value) => value.toMap(),
          ),
      'configVersion': ?configVersion,
      'context':
          ?pulumi.Input.mapOptionalInputValue<Context, Map<String, dynamic>>(
            context,
            (value) => value.toMap(),
          ),
      'control':
          ?pulumi.Input.mapOptionalInputValue<Control, Map<String, dynamic>>(
            control,
            (value) => value.toMap(),
          ),
      'customError':
          ?pulumi.Input.mapOptionalInputValue<
            CustomError,
            Map<String, dynamic>
          >(customError, (value) => value.toMap()),
      'documentation':
          ?pulumi.Input.mapOptionalInputValue<
            Documentation,
            Map<String, dynamic>
          >(documentation, (value) => value.toMap()),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<Endpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) => pulumi.Input.encodeList<Endpoint, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'enums':
          ?pulumi.Input.mapOptionalInputValue<
            List<Enum>,
            List<Map<String, dynamic>>
          >(
            enums,
            (value) => pulumi.Input.encodeList<Enum, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'http': ?pulumi.Input.mapOptionalInputValue<Http, Map<String, dynamic>>(
        http,
        (value) => value.toMap(),
      ),
      'id': ?id,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<Logging, Map<String, dynamic>>(
            logging,
            (value) => value.toMap(),
          ),
      'logs':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogDescriptor>,
            List<Map<String, dynamic>>
          >(
            logs,
            (value) =>
                pulumi.Input.encodeList<LogDescriptor, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'metrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<MetricDescriptor>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<MetricDescriptor, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'monitoredResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitoredResourceDescriptor>,
            List<Map<String, dynamic>>
          >(
            monitoredResources,
            (value) =>
                pulumi.Input.encodeList<
                  MonitoredResourceDescriptor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<Monitoring, Map<String, dynamic>>(
            monitoring,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'producerProjectId': ?producerProjectId,
      'publishing':
          ?pulumi.Input.mapOptionalInputValue<Publishing, Map<String, dynamic>>(
            publishing,
            (value) => value.toMap(),
          ),
      'quota': ?pulumi.Input.mapOptionalInputValue<Quota, Map<String, dynamic>>(
        quota,
        (value) => value.toMap(),
      ),
      'serviceName': serviceName,
      'systemParameters':
          ?pulumi.Input.mapOptionalInputValue<
            SystemParameters,
            Map<String, dynamic>
          >(systemParameters, (value) => value.toMap()),
      'systemTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Type>,
            List<Map<String, dynamic>>
          >(
            systemTypes,
            (value) => pulumi.Input.encodeList<Type, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'title': ?title,
      'types':
          ?pulumi.Input.mapOptionalInputValue<
            List<Type>,
            List<Map<String, dynamic>>
          >(
            types,
            (value) => pulumi.Input.encodeList<Type, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'usage': ?pulumi.Input.mapOptionalInputValue<Usage, Map<String, dynamic>>(
        usage,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apis: pulumi.decodeOptionalInput(
        map['apis'],
        (value) => pulumi.decodeObjectList(value, Api.fromMap),
      ),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        Authentication.fromMap,
      ),
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        Backend.fromMap,
      ),
      billing: pulumi.decodeOptionalObjectInput(
        map['billing'],
        Billing.fromMap,
      ),
      configVersion: pulumi.decodeOptionalInput(
        map['configVersion'],
        pulumi.decodeInt,
      ),
      context: pulumi.decodeOptionalObjectInput(
        map['context'],
        Context.fromMap,
      ),
      control: pulumi.decodeOptionalObjectInput(
        map['control'],
        Control.fromMap,
      ),
      customError: pulumi.decodeOptionalObjectInput(
        map['customError'],
        CustomError.fromMap,
      ),
      documentation: pulumi.decodeOptionalObjectInput(
        map['documentation'],
        Documentation.fromMap,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, Endpoint.fromMap),
      ),
      enums: pulumi.decodeOptionalInput(
        map['enums'],
        (value) => pulumi.decodeObjectList(value, Enum.fromMap),
      ),
      http: pulumi.decodeOptionalObjectInput(map['http'], Http.fromMap),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        Logging.fromMap,
      ),
      logs: pulumi.decodeOptionalInput(
        map['logs'],
        (value) => pulumi.decodeObjectList(value, LogDescriptor.fromMap),
      ),
      metrics: pulumi.decodeOptionalInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(value, MetricDescriptor.fromMap),
      ),
      monitoredResources: pulumi.decodeOptionalInput(
        map['monitoredResources'],
        (value) =>
            pulumi.decodeObjectList(value, MonitoredResourceDescriptor.fromMap),
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        Monitoring.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      producerProjectId: pulumi.decodeOptionalInput(
        map['producerProjectId'],
        pulumi.decodeString,
      ),
      publishing: pulumi.decodeOptionalObjectInput(
        map['publishing'],
        Publishing.fromMap,
      ),
      quota: pulumi.decodeOptionalObjectInput(map['quota'], Quota.fromMap),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      systemParameters: pulumi.decodeOptionalObjectInput(
        map['systemParameters'],
        SystemParameters.fromMap,
      ),
      systemTypes: pulumi.decodeOptionalInput(
        map['systemTypes'],
        (value) => pulumi.decodeObjectList(value, Type.fromMap),
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      types: pulumi.decodeOptionalInput(
        map['types'],
        (value) => pulumi.decodeObjectList(value, Type.fromMap),
      ),
      usage: pulumi.decodeOptionalObjectInput(map['usage'], Usage.fromMap),
    );
  }
}
