// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_function_service_config_direct_vpc_network_interface.dart';
import 'get_function_service_config_secret_environment_variable.dart';
import 'get_function_service_config_secret_volume.dart';

class const GetFunctionServiceConfig({
  /// Whether 100% of traffic is routed to the latest revision. Defaults to true. When false, GCF honors the existing traffic configuration of the underlying Cloud Run service. If that configuration is set to route to LATEST (the default), the new deployment will become LATEST and intercept the traffic. To prevent traffic from shifting, you must manually pin the existing service to a specific revision name in Cloud Run before deploying.
  required final pulumi.Input<bool> allTrafficOnLatestRevision,

  /// The number of CPUs used in a single container instance. Default value is calculated from available memory.
  required final pulumi.Input<String> availableCpu,

  /// The amount of memory available for a function.
  /// Defaults to 256M. Supported units are k, M, G, Mi, Gi. If no unit is
  /// supplied the value is interpreted as bytes.
  required final pulumi.Input<String> availableMemory,

  /// The binary authorization policy to be checked when deploying the Cloud Run service.
  required final pulumi.Input<String> binaryAuthorizationPolicy,

  /// Egress settings for direct VPC. If not provided, it defaults to VPC_EGRESS_PRIVATE_RANGES_ONLY. Possible values: ["VPC_EGRESS_ALL_TRAFFIC", "VPC_EGRESS_PRIVATE_RANGES_ONLY"]
  required final pulumi.Input<String> directVpcEgress,

  /// The Direct VPC network interface for the Cloud Function. Currently only a single Direct VPC is supported.
  required final pulumi.Input<
    List<GetFunctionServiceConfigDirectVpcNetworkInterface>
  >
  directVpcNetworkInterfaces,

  /// Environment variables that shall be available during function execution.
  required final pulumi.Input<Map<String, String>> environmentVariables,

  /// URIs of the Service deployed
  required final pulumi.Input<String> gcfUri,

  /// Available ingress settings. Defaults to "ALLOW_ALL" if unspecified. Default value: "ALLOW_ALL" Possible values: ["ALLOW_ALL", "ALLOW_INTERNAL_ONLY", "ALLOW_INTERNAL_AND_GCLB"]
  required final pulumi.Input<String> ingressSettings,

  /// The limit on the maximum number of function instances that may coexist at a
  /// given time.
  required final pulumi.Input<int> maxInstanceCount,

  /// Sets the maximum number of concurrent requests that each instance can receive. Defaults to 1.
  required final pulumi.Input<int> maxInstanceRequestConcurrency,

  /// The limit on the minimum number of function instances that may coexist at a
  /// given time.
  required final pulumi.Input<int> minInstanceCount,

  /// Secret environment variables configuration.
  required final pulumi.Input<
    List<GetFunctionServiceConfigSecretEnvironmentVariable>
  >
  secretEnvironmentVariables,

  /// Secret volumes configuration.
  required final pulumi.Input<List<GetFunctionServiceConfigSecretVolume>>
  secretVolumes,

  /// Name of the service associated with a Function.
  required final pulumi.Input<String> service,

  /// The email of the service account for this function.
  required final pulumi.Input<String> serviceAccountEmail,

  /// The function execution timeout. Execution is considered failed and
  /// can be terminated if the function is not completed at the end of the
  /// timeout period. Defaults to 60 seconds.
  required final pulumi.Input<int> timeoutSeconds,

  /// URI of the Service deployed.
  required final pulumi.Input<String> uri,

  /// The Serverless VPC Access connector that this cloud function can connect to.
  required final pulumi.Input<String> vpcConnector,

  /// Available egress settings. Possible values: ["VPC_CONNECTOR_EGRESS_SETTINGS_UNSPECIFIED", "PRIVATE_RANGES_ONLY", "ALL_TRAFFIC"]
  required final pulumi.Input<String> vpcConnectorEgressSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allTrafficOnLatestRevision': allTrafficOnLatestRevision,
      'availableCpu': availableCpu,
      'availableMemory': availableMemory,
      'binaryAuthorizationPolicy': binaryAuthorizationPolicy,
      'directVpcEgress': directVpcEgress,
      'directVpcNetworkInterfaces':
          pulumi.Input.mapInputValue<
            List<GetFunctionServiceConfigDirectVpcNetworkInterface>,
            List<Map<String, dynamic>>
          >(
            directVpcNetworkInterfaces,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionServiceConfigDirectVpcNetworkInterface,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentVariables': environmentVariables,
      'gcfUri': gcfUri,
      'ingressSettings': ingressSettings,
      'maxInstanceCount': maxInstanceCount,
      'maxInstanceRequestConcurrency': maxInstanceRequestConcurrency,
      'minInstanceCount': minInstanceCount,
      'secretEnvironmentVariables':
          pulumi.Input.mapInputValue<
            List<GetFunctionServiceConfigSecretEnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            secretEnvironmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionServiceConfigSecretEnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretVolumes':
          pulumi.Input.mapInputValue<
            List<GetFunctionServiceConfigSecretVolume>,
            List<Map<String, dynamic>>
          >(
            secretVolumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetFunctionServiceConfigSecretVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'service': service,
      'serviceAccountEmail': serviceAccountEmail,
      'timeoutSeconds': timeoutSeconds,
      'uri': uri,
      'vpcConnector': vpcConnector,
      'vpcConnectorEgressSettings': vpcConnectorEgressSettings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allTrafficOnLatestRevision: pulumi.decodeInput(
        map['allTrafficOnLatestRevision'],
        pulumi.decodeBool,
      ),
      availableCpu: pulumi.decodeInput(
        map['availableCpu'],
        pulumi.decodeString,
      ),
      availableMemory: pulumi.decodeInput(
        map['availableMemory'],
        pulumi.decodeString,
      ),
      binaryAuthorizationPolicy: pulumi.decodeInput(
        map['binaryAuthorizationPolicy'],
        pulumi.decodeString,
      ),
      directVpcEgress: pulumi.decodeInput(
        map['directVpcEgress'],
        pulumi.decodeString,
      ),
      directVpcNetworkInterfaces: pulumi.decodeInput(
        map['directVpcNetworkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionServiceConfigDirectVpcNetworkInterface.fromMap,
        ),
      ),
      environmentVariables: pulumi.decodeInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gcfUri: pulumi.decodeInput(map['gcfUri'], pulumi.decodeString),
      ingressSettings: pulumi.decodeInput(
        map['ingressSettings'],
        pulumi.decodeString,
      ),
      maxInstanceCount: pulumi.decodeInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      maxInstanceRequestConcurrency: pulumi.decodeInput(
        map['maxInstanceRequestConcurrency'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      secretEnvironmentVariables: pulumi.decodeInput(
        map['secretEnvironmentVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionServiceConfigSecretEnvironmentVariable.fromMap,
        ),
      ),
      secretVolumes: pulumi.decodeInput(
        map['secretVolumes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFunctionServiceConfigSecretVolume.fromMap,
        ),
      ),
      service: pulumi.decodeInput(map['service'], pulumi.decodeString),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      timeoutSeconds: pulumi.decodeInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      vpcConnector: pulumi.decodeInput(
        map['vpcConnector'],
        pulumi.decodeString,
      ),
      vpcConnectorEgressSettings: pulumi.decodeInput(
        map['vpcConnectorEgressSettings'],
        pulumi.decodeString,
      ),
    );
  }
}
