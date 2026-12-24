// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_build_deployment_quota.dart';

/// {@template pulumi_appplatform_spring_cloud_build_deployment_spring_cloud_build_deployment_args_doc}
/// The set of arguments for SpringCloudBuildDeployment.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_build_deployment_spring_cloud_build_deployment_args_doc}
class const SpringCloudBuildDeploymentArgs({
  /// A JSON object that contains the addon configurations of the Spring Cloud Build Deployment.
  final pulumi.Input<String?>? addonJson,

  /// Specifies a list of Spring Cloud Application Performance Monitoring IDs.
  final pulumi.Input<List<String>?>? applicationPerformanceMonitoringIds,

  /// The ID of the Spring Cloud Build Result.
  required final pulumi.Input<String> buildResultId,

  /// Specifies the environment variables of the Spring Cloud Deployment as a map of key-value pairs.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Specifies the required instance count of the Spring Cloud Deployment. Possible Values are between `1` and `500`. Defaults to `1` if not specified.
  final pulumi.Input<int?>? instanceCount,

  /// The name which should be used for this Spring Cloud Build Deployment. Changing this forces a new Spring Cloud Build Deployment to be created.
  final pulumi.Input<String?>? name,

  /// A `quota` block as defined below.
  final pulumi.Input<SpringCloudBuildDeploymentQuota?>? quota,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Build Deployment to be created.
  required final pulumi.Input<String> springCloudAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonJson': ?addonJson,
      'applicationPerformanceMonitoringIds':
          ?applicationPerformanceMonitoringIds,
      'buildResultId': buildResultId,
      'environmentVariables': ?environmentVariables,
      'instanceCount': ?instanceCount,
      'name': ?name,
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudBuildDeploymentQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'springCloudAppId': springCloudAppId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addonJson: pulumi.decodeOptionalInput(
        map['addonJson'],
        pulumi.decodeString,
      ),
      applicationPerformanceMonitoringIds: pulumi.decodeOptionalInput(
        map['applicationPerformanceMonitoringIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      buildResultId: pulumi.decodeInput(
        map['buildResultId'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        SpringCloudBuildDeploymentQuota.fromMap,
      ),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
