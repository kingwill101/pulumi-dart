// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_config_handler_response_appengine_v1beta.dart';
import 'automatic_scaling_response_appengine_v1beta.dart';
import 'basic_scaling_response_appengine_v1beta.dart';
import 'deployment_response_appengine_v1beta.dart';
import 'endpoints_api_service_response_appengine_v1beta.dart';
import 'entrypoint_response_appengine_v1beta.dart';
import 'error_handler_response_appengine_v1beta.dart';
import 'flexible_runtime_settings_response_appengine_v1beta.dart';
import 'health_check_response_appengine_v1beta.dart';
import 'library_response_appengine_v1beta.dart';
import 'liveness_check_response_appengine_v1beta.dart';
import 'manual_scaling_response_appengine_v1beta.dart';
import 'network_response_appengine_v1beta.dart';
import 'readiness_check_response_appengine_v1beta.dart';
import 'resources_response_appengine_v1beta.dart';
import 'url_map_response_appengine_v1beta.dart';
import 'vpc_access_connector_response_appengine_v1beta.dart';

/// Result data returned by getVersion.
class const GetVersionAppengineV1betaResult({
  /// Serving configuration for Google Cloud Endpoints (https://cloud.google.com/endpoints).Only returned in GET requests if view=FULL is set.
  final ApiConfigHandlerResponseAppengineV1beta? apiConfig,

  /// Allows App Engine second generation runtimes to access the legacy bundled services.
  final bool? appEngineApis,

  /// Automatic scaling is based on request rate, response latencies, and other application metrics. Instances are dynamically created and destroyed as needed in order to handle traffic.
  final AutomaticScalingResponseAppengineV1beta? automaticScaling,

  /// A service with basic scaling will create an instance when the application receives a request. The instance will be turned down when the app becomes idle. Basic scaling is ideal for work that is intermittent or driven by user activity.
  final BasicScalingResponseAppengineV1beta? basicScaling,

  /// Metadata settings that are supplied to this version to enable beta runtime features.
  final Map<String, String>? betaSettings,

  /// Environment variables available to the build environment.Only returned in GET requests if view=FULL is set.
  final Map<String, String>? buildEnvVariables,

  /// Time that this version was created.
  final String? createTime,

  /// Email address of the user who created this version.
  final String? createdBy,

  /// Duration that static files should be cached by web proxies and browsers. Only applicable if the corresponding StaticFilesHandler (https://cloud.google.com/appengine/docs/admin-api/reference/rest/v1beta/apps.services.versions#StaticFilesHandler) does not specify its own expiration time.Only returned in GET requests if view=FULL is set.
  final String? defaultExpiration,

  /// Code and application artifacts that make up this version.Only returned in GET requests if view=FULL is set.
  final DeploymentResponseAppengineV1beta? deployment,

  /// Total size in bytes of all the files that are included in this version and currently hosted on the App Engine disk.
  final String? diskUsageBytes,

  /// Cloud Endpoints configuration.If endpoints_api_service is set, the Cloud Endpoints Extensible Service Proxy will be provided to serve the API implemented by the app.
  final EndpointsApiServiceResponseAppengineV1beta? endpointsApiService,

  /// The entrypoint for the application.
  final EntrypointResponseAppengineV1beta? entrypoint,

  /// App Engine execution environment for this version.Defaults to standard.
  final String? env,

  /// Environment variables available to the application.Only returned in GET requests if view=FULL is set.
  final Map<String, String>? envVariables,

  /// Custom static error pages. Limited to 10KB per page.Only returned in GET requests if view=FULL is set.
  final List<ErrorHandlerResponseAppengineV1beta>? errorHandlers,

  /// Settings for App Engine flexible runtimes.
  final FlexibleRuntimeSettingsResponseAppengineV1beta? flexibleRuntimeSettings,

  /// Additional Google Generated Customer Metadata, this field won't be provided by default and can be requested by setting the IncludeExtraData field in GetVersionRequest
  final Map<String, String>? generatedCustomerMetadata,

  /// An ordered list of URL-matching patterns that should be applied to incoming requests. The first matching URL handles the request and other request handlers are not attempted.Only returned in GET requests if view=FULL is set.
  final List<UrlMapResponseAppengineV1beta>? handlers,

  /// Configures health checking for instances. Unhealthy instances are stopped and replaced with new instances. Only applicable in the App Engine flexible environment.
  final HealthCheckResponseAppengineV1beta? healthCheck,

  /// Before an application can receive email or XMPP messages, the application must be configured to enable the service.
  final List<String>? inboundServices,

  /// Instance class that is used to run this version. Valid values are: AutomaticScaling: F1, F2, F4, F4_1G ManualScaling or BasicScaling: B1, B2, B4, B8, B4_1GDefaults to F1 for AutomaticScaling and B1 for ManualScaling or BasicScaling.
  final String? instanceClass,

  /// Configuration for third-party Python runtime libraries that are required by the application.Only returned in GET requests if view=FULL is set.
  final List<LibraryResponseAppengineV1beta>? libraries,

  /// Configures liveness health checking for instances. Unhealthy instances are stopped and replaced with new instances
  final LivenessCheckResponseAppengineV1beta? livenessCheck,

  /// A service with manual scaling runs continuously, allowing you to perform complex initialization and rely on the state of its memory over time. Manually scaled versions are sometimes referred to as "backends".
  final ManualScalingResponseAppengineV1beta? manualScaling,

  /// Full path to the Version resource in the API. Example: apps/myapp/services/default/versions/v1.
  final String? name,

  /// Extra network settings. Only applicable in the App Engine flexible environment.
  final NetworkResponseAppengineV1beta? network,

  /// Files that match this pattern will not be built into this version. Only applicable for Go runtimes.Only returned in GET requests if view=FULL is set.
  final String? nobuildFilesRegex,

  /// Configures readiness health checking for instances. Unhealthy instances are not put into the backend traffic rotation.
  final ReadinessCheckResponseAppengineV1beta? readinessCheck,

  /// Machine resources for this version. Only applicable in the App Engine flexible environment.
  final ResourcesResponseAppengineV1beta? resources,

  /// Desired runtime. Example: python27.
  final String? runtime,

  /// The version of the API in the given runtime environment. Please see the app.yaml reference for valid values at https://cloud.google.com/appengine/docs/standard//config/appref
  final String? runtimeApiVersion,

  /// The channel of the runtime to use. Only available for some runtimes. Defaults to the default channel.
  final String? runtimeChannel,

  /// The path or name of the app's main executable.
  final String? runtimeMainExecutablePath,

  /// The identity that the deployed version will run as. Admin API will use the App Engine Appspot service account as default if this field is neither provided in app.yaml file nor through CLI flag.
  final String? serviceAccount,

  /// Current serving status of this version. Only the versions with a SERVING status create instances and can be billed.SERVING_STATUS_UNSPECIFIED is an invalid value. Defaults to SERVING.
  final String? servingStatus,

  /// Whether multiple requests can be dispatched to this version at once.
  final bool? threadsafe,

  /// Serving URL for this version. Example: "https://myversion-dot-myservice-dot-myapp.appspot.com"
  final String? versionUrl,

  /// Whether to deploy this version in a container on a virtual machine.
  final bool? vm,

  /// Enables VPC connectivity for standard apps.
  final VpcAccessConnectorResponseAppengineV1beta? vpcAccessConnector,

  /// The Google Compute Engine zones that are supported by this version in the App Engine flexible environment. Deprecated.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiConfig': ?apiConfig?.toMap(),
      'appEngineApis': ?appEngineApis,
      'automaticScaling': ?automaticScaling?.toMap(),
      'basicScaling': ?basicScaling?.toMap(),
      'betaSettings': ?betaSettings,
      'buildEnvVariables': ?buildEnvVariables,
      'createTime': ?createTime,
      'createdBy': ?createdBy,
      'defaultExpiration': ?defaultExpiration,
      'deployment': ?deployment?.toMap(),
      'diskUsageBytes': ?diskUsageBytes,
      'endpointsApiService': ?endpointsApiService?.toMap(),
      'entrypoint': ?entrypoint?.toMap(),
      'env': ?env,
      'envVariables': ?envVariables,
      'errorHandlers': ?switch (errorHandlers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ErrorHandlerResponseAppengineV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'flexibleRuntimeSettings': ?flexibleRuntimeSettings?.toMap(),
      'generatedCustomerMetadata': ?generatedCustomerMetadata,
      'handlers': ?switch (handlers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            UrlMapResponseAppengineV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'healthCheck': ?healthCheck?.toMap(),
      'inboundServices': ?inboundServices,
      'instanceClass': ?instanceClass,
      'libraries': ?switch (libraries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            LibraryResponseAppengineV1beta,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'livenessCheck': ?livenessCheck?.toMap(),
      'manualScaling': ?manualScaling?.toMap(),
      'name': ?name,
      'network': ?network?.toMap(),
      'nobuildFilesRegex': ?nobuildFilesRegex,
      'readinessCheck': ?readinessCheck?.toMap(),
      'resources': ?resources?.toMap(),
      'runtime': ?runtime,
      'runtimeApiVersion': ?runtimeApiVersion,
      'runtimeChannel': ?runtimeChannel,
      'runtimeMainExecutablePath': ?runtimeMainExecutablePath,
      'serviceAccount': ?serviceAccount,
      'servingStatus': ?servingStatus,
      'threadsafe': ?threadsafe,
      'versionUrl': ?versionUrl,
      'vm': ?vm,
      'vpcAccessConnector': ?vpcAccessConnector?.toMap(),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiConfig: pulumi.decodeNullableObject(
        map['apiConfig'],
        ApiConfigHandlerResponseAppengineV1beta.fromMap,
      ),
      appEngineApis: pulumi.decodeOptional(
        map['appEngineApis'],
        pulumi.decodeBool,
      ),
      automaticScaling: pulumi.decodeNullableObject(
        map['automaticScaling'],
        AutomaticScalingResponseAppengineV1beta.fromMap,
      ),
      basicScaling: pulumi.decodeNullableObject(
        map['basicScaling'],
        BasicScalingResponseAppengineV1beta.fromMap,
      ),
      betaSettings: pulumi.decodeOptional(
        map['betaSettings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildEnvVariables: pulumi.decodeOptional(
        map['buildEnvVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      defaultExpiration: pulumi.decodeOptional(
        map['defaultExpiration'],
        pulumi.decodeString,
      ),
      deployment: pulumi.decodeNullableObject(
        map['deployment'],
        DeploymentResponseAppengineV1beta.fromMap,
      ),
      diskUsageBytes: pulumi.decodeOptional(
        map['diskUsageBytes'],
        pulumi.decodeString,
      ),
      endpointsApiService: pulumi.decodeNullableObject(
        map['endpointsApiService'],
        EndpointsApiServiceResponseAppengineV1beta.fromMap,
      ),
      entrypoint: pulumi.decodeNullableObject(
        map['entrypoint'],
        EntrypointResponseAppengineV1beta.fromMap,
      ),
      env: pulumi.decodeOptional(map['env'], pulumi.decodeString),
      envVariables: pulumi.decodeOptional(
        map['envVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      errorHandlers: pulumi.decodeOptional(
        map['errorHandlers'],
        (value) => pulumi.decodeObjectList(
          value,
          ErrorHandlerResponseAppengineV1beta.fromMap,
        ),
      ),
      flexibleRuntimeSettings: pulumi.decodeNullableObject(
        map['flexibleRuntimeSettings'],
        FlexibleRuntimeSettingsResponseAppengineV1beta.fromMap,
      ),
      generatedCustomerMetadata: pulumi.decodeOptional(
        map['generatedCustomerMetadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      handlers: pulumi.decodeOptional(
        map['handlers'],
        (value) => pulumi.decodeObjectList(
          value,
          UrlMapResponseAppengineV1beta.fromMap,
        ),
      ),
      healthCheck: pulumi.decodeNullableObject(
        map['healthCheck'],
        HealthCheckResponseAppengineV1beta.fromMap,
      ),
      inboundServices: pulumi.decodeOptional(
        map['inboundServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      instanceClass: pulumi.decodeOptional(
        map['instanceClass'],
        pulumi.decodeString,
      ),
      libraries: pulumi.decodeOptional(
        map['libraries'],
        (value) => pulumi.decodeObjectList(
          value,
          LibraryResponseAppengineV1beta.fromMap,
        ),
      ),
      livenessCheck: pulumi.decodeNullableObject(
        map['livenessCheck'],
        LivenessCheckResponseAppengineV1beta.fromMap,
      ),
      manualScaling: pulumi.decodeNullableObject(
        map['manualScaling'],
        ManualScalingResponseAppengineV1beta.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeNullableObject(
        map['network'],
        NetworkResponseAppengineV1beta.fromMap,
      ),
      nobuildFilesRegex: pulumi.decodeOptional(
        map['nobuildFilesRegex'],
        pulumi.decodeString,
      ),
      readinessCheck: pulumi.decodeNullableObject(
        map['readinessCheck'],
        ReadinessCheckResponseAppengineV1beta.fromMap,
      ),
      resources: pulumi.decodeNullableObject(
        map['resources'],
        ResourcesResponseAppengineV1beta.fromMap,
      ),
      runtime: pulumi.decodeOptional(map['runtime'], pulumi.decodeString),
      runtimeApiVersion: pulumi.decodeOptional(
        map['runtimeApiVersion'],
        pulumi.decodeString,
      ),
      runtimeChannel: pulumi.decodeOptional(
        map['runtimeChannel'],
        pulumi.decodeString,
      ),
      runtimeMainExecutablePath: pulumi.decodeOptional(
        map['runtimeMainExecutablePath'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      servingStatus: pulumi.decodeOptional(
        map['servingStatus'],
        pulumi.decodeString,
      ),
      threadsafe: pulumi.decodeOptional(map['threadsafe'], pulumi.decodeBool),
      versionUrl: pulumi.decodeOptional(map['versionUrl'], pulumi.decodeString),
      vm: pulumi.decodeOptional(map['vm'], pulumi.decodeBool),
      vpcAccessConnector: pulumi.decodeNullableObject(
        map['vpcAccessConnector'],
        VpcAccessConnectorResponseAppengineV1beta.fromMap,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
