// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_service_config_direct_vpc_network_interface.dart';
import 'function_service_config_secret_environment_variable.dart';
import 'function_service_config_secret_volume.dart';

class const FunctionServiceConfig({
  /// Whether 100% of traffic is routed to the latest revision. Defaults to true. When false, GCF honors the existing traffic configuration of the underlying Cloud Run service. If that configuration is set to route to LATEST (the default), the new deployment will become LATEST and intercept the traffic. To prevent traffic from shifting, you must manually pin the existing service to a specific revision name in Cloud Run before deploying.
  final pulumi.Input<bool?>? allTrafficOnLatestRevision,

  /// The number of CPUs used in a single container instance. Default value is calculated from available memory.
  final pulumi.Input<String?>? availableCpu,

  /// The amount of memory available for a function.
  /// Defaults to 256M. Supported units are k, M, G, Mi, Gi. If no unit is
  /// supplied the value is interpreted as bytes.
  final pulumi.Input<String?>? availableMemory,

  /// The binary authorization policy to be checked when deploying the Cloud Run service.
  final pulumi.Input<String?>? binaryAuthorizationPolicy,

  /// Egress settings for direct VPC. If not provided, it defaults to VPC_EGRESS_PRIVATE_RANGES_ONLY.
  /// Possible values are: `VPC_EGRESS_ALL_TRAFFIC`, `VPC_EGRESS_PRIVATE_RANGES_ONLY`.
  final pulumi.Input<String?>? directVpcEgress,

  /// The Direct VPC network interface for the Cloud Function. Currently only a single Direct VPC is supported.
  /// Structure is documented below.
  final pulumi.Input<List<FunctionServiceConfigDirectVpcNetworkInterface>?>?
  directVpcNetworkInterfaces,

  /// Environment variables that shall be available during function execution.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// (Output)
  /// URIs of the Service deployed
  final pulumi.Input<String?>? gcfUri,

  /// Available ingress settings. Defaults to "ALLOW_ALL" if unspecified.
  /// Default value is `ALLOW_ALL`.
  /// Possible values are: `ALLOW_ALL`, `ALLOW_INTERNAL_ONLY`, `ALLOW_INTERNAL_AND_GCLB`.
  final pulumi.Input<String?>? ingressSettings,

  /// The limit on the maximum number of function instances that may coexist at a
  /// given time.
  final pulumi.Input<int?>? maxInstanceCount,

  /// Sets the maximum number of concurrent requests that each instance can receive. Defaults to 1.
  final pulumi.Input<int?>? maxInstanceRequestConcurrency,

  /// The limit on the minimum number of function instances that may coexist at a
  /// given time.
  final pulumi.Input<int?>? minInstanceCount,

  /// Secret environment variables configuration.
  /// Structure is documented below.
  final pulumi.Input<List<FunctionServiceConfigSecretEnvironmentVariable>?>?
  secretEnvironmentVariables,

  /// Secret volumes configuration.
  /// Structure is documented below.
  final pulumi.Input<List<FunctionServiceConfigSecretVolume>?>? secretVolumes,

  /// (Output)
  /// Name of the service associated with a Function.
  final pulumi.Input<String?>? service,

  /// The email of the service account for this function.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The function execution timeout. Execution is considered failed and
  /// can be terminated if the function is not completed at the end of the
  /// timeout period. Defaults to 60 seconds.
  final pulumi.Input<int?>? timeoutSeconds,

  /// (Output)
  /// URI of the Service deployed.
  final pulumi.Input<String?>? uri,

  /// The Serverless VPC Access connector that this cloud function can connect to.
  final pulumi.Input<String?>? vpcConnector,

  /// Available egress settings.
  /// Possible values are: `VPC_CONNECTOR_EGRESS_SETTINGS_UNSPECIFIED`, `PRIVATE_RANGES_ONLY`, `ALL_TRAFFIC`.
  final pulumi.Input<String?>? vpcConnectorEgressSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allTrafficOnLatestRevision': ?allTrafficOnLatestRevision,
      'availableCpu': ?availableCpu,
      'availableMemory': ?availableMemory,
      'binaryAuthorizationPolicy': ?binaryAuthorizationPolicy,
      'directVpcEgress': ?directVpcEgress,
      'directVpcNetworkInterfaces':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionServiceConfigDirectVpcNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            directVpcNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionServiceConfigDirectVpcNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentVariables': ?environmentVariables,
      'gcfUri': ?gcfUri,
      'ingressSettings': ?ingressSettings,
      'maxInstanceCount': ?maxInstanceCount,
      'maxInstanceRequestConcurrency': ?maxInstanceRequestConcurrency,
      'minInstanceCount': ?minInstanceCount,
      'secretEnvironmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionServiceConfigSecretEnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            secretEnvironmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionServiceConfigSecretEnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretVolumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<FunctionServiceConfigSecretVolume>,
            List<Map<String, dynamic>>
          >(
            secretVolumes,
            (value) =>
                pulumi.Input.encodeList<
                  FunctionServiceConfigSecretVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'service': ?service,
      'serviceAccountEmail': ?serviceAccountEmail,
      'timeoutSeconds': ?timeoutSeconds,
      'uri': ?uri,
      'vpcConnector': ?vpcConnector,
      'vpcConnectorEgressSettings': ?vpcConnectorEgressSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allTrafficOnLatestRevision: pulumi.decodeOptionalInput(
        map['allTrafficOnLatestRevision'],
        pulumi.decodeBool,
      ),
      availableCpu: pulumi.decodeOptionalInput(
        map['availableCpu'],
        pulumi.decodeString,
      ),
      availableMemory: pulumi.decodeOptionalInput(
        map['availableMemory'],
        pulumi.decodeString,
      ),
      binaryAuthorizationPolicy: pulumi.decodeOptionalInput(
        map['binaryAuthorizationPolicy'],
        pulumi.decodeString,
      ),
      directVpcEgress: pulumi.decodeOptionalInput(
        map['directVpcEgress'],
        pulumi.decodeString,
      ),
      directVpcNetworkInterfaces: pulumi.decodeOptionalInput(
        map['directVpcNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionServiceConfigDirectVpcNetworkInterface.fromMap,
        ),
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gcfUri: pulumi.decodeOptionalInput(map['gcfUri'], pulumi.decodeString),
      ingressSettings: pulumi.decodeOptionalInput(
        map['ingressSettings'],
        pulumi.decodeString,
      ),
      maxInstanceCount: pulumi.decodeOptionalInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      maxInstanceRequestConcurrency: pulumi.decodeOptionalInput(
        map['maxInstanceRequestConcurrency'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      secretEnvironmentVariables: pulumi.decodeOptionalInput(
        map['secretEnvironmentVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionServiceConfigSecretEnvironmentVariable.fromMap,
        ),
      ),
      secretVolumes: pulumi.decodeOptionalInput(
        map['secretVolumes'],
        (value) => pulumi.decodeObjectList(
          value,
          FunctionServiceConfigSecretVolume.fromMap,
        ),
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      vpcConnector: pulumi.decodeOptionalInput(
        map['vpcConnector'],
        pulumi.decodeString,
      ),
      vpcConnectorEgressSettings: pulumi.decodeOptionalInput(
        map['vpcConnectorEgressSettings'],
        pulumi.decodeString,
      ),
    );
  }
}
