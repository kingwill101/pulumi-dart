// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_env_var_cloudfunctions_v2alpha.dart';
import 'secret_volume_cloudfunctions_v2alpha.dart';
import 'service_config_ingress_settings_cloudfunctions_v2alpha.dart';
import 'service_config_security_level_cloudfunctions_v2alpha.dart';
import 'service_config_vpc_connector_egress_settings_cloudfunctions_v2alpha.dart';

/// Describes the Service being deployed. Currently Supported : Cloud Run (fully managed).
class const ServiceConfigCloudfunctionsV2alpha({
  /// Whether 100% of traffic is routed to the latest revision. On CreateFunction and UpdateFunction, when set to true, the revision being deployed will serve 100% of traffic, ignoring any traffic split settings, if any. On GetFunction, true will be returned if the latest revision is serving 100% of traffic.
  final pulumi.Input<bool?>? allTrafficOnLatestRevision,

  /// [Preview] The number of CPUs used in a single container instance. Default value is calculated from available memory. Supports the same values as Cloud Run, see https://cloud.google.com/run/docs/reference/rest/v1/Container#resourcerequirements Example: "1" indicates 1 vCPU
  final pulumi.Input<String?>? availableCpu,

  /// The amount of memory available for a function. Defaults to 256M. Supported units are k, M, G, Mi, Gi. If no unit is supplied the value is interpreted as bytes. See https://github.com/kubernetes/kubernetes/blob/master/staging/src/k8s.io/apimachinery/pkg/api/resource/quantity.go a full description.
  final pulumi.Input<String?>? availableMemory,

  /// Environment variables that shall be available during function execution.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// The ingress settings for the function, controlling what traffic can reach it.
  final pulumi.Input<ServiceConfigIngressSettingsCloudfunctionsV2alpha?>?
  ingressSettings,

  /// The limit on the maximum number of function instances that may coexist at a given time. In some cases, such as rapid traffic surges, Cloud Functions may, for a short period of time, create more instances than the specified max instances limit. If your function cannot tolerate this temporary behavior, you may want to factor in a safety margin and set a lower max instances value than your function can tolerate. See the [Max Instances](https://cloud.google.com/functions/docs/max-instances) Guide for more details.
  final pulumi.Input<int?>? maxInstanceCount,

  /// [Preview] Sets the maximum number of concurrent requests that each instance can receive. Defaults to 1.
  final pulumi.Input<int?>? maxInstanceRequestConcurrency,

  /// The limit on the minimum number of function instances that may coexist at a given time. Function instances are kept in idle state for a short period after they finished executing the request to reduce cold start time for subsequent requests. Setting a minimum instance count will ensure that the given number of instances are kept running in idle state always. This can help with cold start times when jump in incoming request count occurs after the idle instance would have been stopped in the default case.
  final pulumi.Input<int?>? minInstanceCount,

  /// Secret environment variables configuration.
  final pulumi.Input<List<SecretEnvVarCloudfunctionsV2alpha>?>?
  secretEnvironmentVariables,

  /// Secret volumes configuration.
  final pulumi.Input<List<SecretVolumeCloudfunctionsV2alpha>?>? secretVolumes,

  /// Security level configure whether the function only accepts https. This configuration is only applicable to 1st Gen functions with Http trigger. By default https is optional for 1st Gen functions; 2nd Gen functions are https ONLY.
  final pulumi.Input<ServiceConfigSecurityLevelCloudfunctionsV2alpha?>?
  securityLevel,

  /// The email of the service's service account. If empty, defaults to `{project_number}-compute@developer.gserviceaccount.com`.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// The function execution timeout. Execution is considered failed and can be terminated if the function is not completed at the end of the timeout period. Defaults to 60 seconds.
  final pulumi.Input<int?>? timeoutSeconds,

  /// The Serverless VPC Access connector that this cloud function can connect to. The format of this field is `projects/*/locations/*/connectors/*`.
  final pulumi.Input<String?>? vpcConnector,

  /// The egress settings for the connector, controlling what traffic is diverted through it.
  final pulumi.Input<
    ServiceConfigVpcConnectorEgressSettingsCloudfunctionsV2alpha?
  >?
  vpcConnectorEgressSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allTrafficOnLatestRevision': ?allTrafficOnLatestRevision,
      'availableCpu': ?availableCpu,
      'availableMemory': ?availableMemory,
      'environmentVariables': ?environmentVariables,
      'ingressSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConfigIngressSettingsCloudfunctionsV2alpha,
            String
          >(ingressSettings, (value) => value.wireValue),
      'maxInstanceCount': ?maxInstanceCount,
      'maxInstanceRequestConcurrency': ?maxInstanceRequestConcurrency,
      'minInstanceCount': ?minInstanceCount,
      'secretEnvironmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretEnvVarCloudfunctionsV2alpha>,
            List<Map<String, dynamic>>
          >(
            secretEnvironmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  SecretEnvVarCloudfunctionsV2alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secretVolumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecretVolumeCloudfunctionsV2alpha>,
            List<Map<String, dynamic>>
          >(
            secretVolumes,
            (value) =>
                pulumi.Input.encodeList<
                  SecretVolumeCloudfunctionsV2alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityLevel':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConfigSecurityLevelCloudfunctionsV2alpha,
            String
          >(securityLevel, (value) => value.wireValue),
      'serviceAccountEmail': ?serviceAccountEmail,
      'timeoutSeconds': ?timeoutSeconds,
      'vpcConnector': ?vpcConnector,
      'vpcConnectorEgressSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceConfigVpcConnectorEgressSettingsCloudfunctionsV2alpha,
            String
          >(vpcConnectorEgressSettings, (value) => value.wireValue),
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
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ingressSettings: pulumi.decodeEnumOptionalInput(
        map['ingressSettings'],
        ServiceConfigIngressSettingsCloudfunctionsV2alpha.fromValue,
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
          SecretEnvVarCloudfunctionsV2alpha.fromMap,
        ),
      ),
      secretVolumes: pulumi.decodeOptionalInput(
        map['secretVolumes'],
        (value) => pulumi.decodeObjectList(
          value,
          SecretVolumeCloudfunctionsV2alpha.fromMap,
        ),
      ),
      securityLevel: pulumi.decodeEnumOptionalInput(
        map['securityLevel'],
        ServiceConfigSecurityLevelCloudfunctionsV2alpha.fromValue,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
      vpcConnector: pulumi.decodeOptionalInput(
        map['vpcConnector'],
        pulumi.decodeString,
      ),
      vpcConnectorEgressSettings: pulumi.decodeEnumOptionalInput(
        map['vpcConnectorEgressSettings'],
        ServiceConfigVpcConnectorEgressSettingsCloudfunctionsV2alpha.fromValue,
      ),
    );
  }
}
