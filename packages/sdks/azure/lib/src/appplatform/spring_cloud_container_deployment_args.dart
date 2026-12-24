// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spring_cloud_container_deployment_quota.dart';

/// {@template pulumi_appplatform_spring_cloud_container_deployment_spring_cloud_container_deployment_args_doc}
/// The set of arguments for SpringCloudContainerDeployment.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_container_deployment_spring_cloud_container_deployment_args_doc}
class const SpringCloudContainerDeploymentArgs({
  /// A JSON object that contains the addon configurations of the Spring Cloud Container Deployment.
  final pulumi.Input<String?>? addonJson,

  /// Specifies a list of Spring Cloud Application Performance Monitoring IDs.
  final pulumi.Input<List<String>?>? applicationPerformanceMonitoringIds,

  /// Specifies the arguments to the entrypoint. The docker image's `CMD` is used if not specified.
  final pulumi.Input<List<String>?>? arguments,

  /// Specifies the entrypoint array. It will not be executed within a shell. The docker image's `ENTRYPOINT` is used if not specified.
  final pulumi.Input<List<String>?>? commands,

  /// Specifies the environment variables of the Spring Cloud Deployment as a map of key-value pairs.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Container image of the custom container. This should be in the form of `&lt;repository&gt;:&lt;tag&gt;` without the server name of the registry.
  required final pulumi.Input<String> image,

  /// Specifies the required instance count of the Spring Cloud Deployment. Possible Values are between `1` and `500`. Defaults to `1` if not specified.
  final pulumi.Input<int?>? instanceCount,

  /// Specifies the language framework of the container image. The only possible value is `springboot`.
  final pulumi.Input<String?>? languageFramework,

  /// The name which should be used for this Spring Cloud Container Deployment. Changing this forces a new Spring Cloud Container Deployment to be created.
  final pulumi.Input<String?>? name,

  /// A `quota` block as defined below.
  final pulumi.Input<SpringCloudContainerDeploymentQuota?>? quota,

  /// The name of the registry that contains the container image.
  required final pulumi.Input<String> server,

  /// The ID of the Spring Cloud Service. Changing this forces a new Spring Cloud Container Deployment to be created.
  required final pulumi.Input<String> springCloudAppId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addonJson': ?addonJson,
      'applicationPerformanceMonitoringIds':
          ?applicationPerformanceMonitoringIds,
      'arguments': ?arguments,
      'commands': ?commands,
      'environmentVariables': ?environmentVariables,
      'image': image,
      'instanceCount': ?instanceCount,
      'languageFramework': ?languageFramework,
      'name': ?name,
      'quota':
          ?pulumi.Input.mapOptionalInputValue<
            SpringCloudContainerDeploymentQuota,
            Map<String, dynamic>
          >(quota, (value) => value.toMap()),
      'server': server,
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
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      instanceCount: pulumi.decodeOptionalInput(
        map['instanceCount'],
        pulumi.decodeInt,
      ),
      languageFramework: pulumi.decodeOptionalInput(
        map['languageFramework'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      quota: pulumi.decodeOptionalObjectInput(
        map['quota'],
        SpringCloudContainerDeploymentQuota.fromMap,
      ),
      server: pulumi.decodeInput(map['server'], pulumi.decodeString),
      springCloudAppId: pulumi.decodeInput(
        map['springCloudAppId'],
        pulumi.decodeString,
      ),
    );
  }
}
