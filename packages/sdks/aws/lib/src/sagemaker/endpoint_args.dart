// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_deployment_config.dart';

/// {@template pulumi_sagemaker_endpoint_endpoint_args_doc}
/// The set of arguments for Endpoint.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_endpoint_endpoint_args_doc}
class const EndpointArgs({
  /// The deployment configuration for an endpoint, which contains the desired deployment strategy and rollback configurations. See Deployment Config.
  final pulumi.Input<EndpointDeploymentConfig?>? deploymentConfig,

  /// The name of the endpoint configuration to use.
  required final pulumi.Input<String> endpointConfigName,

  /// The name of the endpoint. If omitted, the provider will assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfig,
            Map<String, dynamic>
          >(deploymentConfig, (value) => value.toMap()),
      'endpointConfigName': endpointConfigName,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentConfig: pulumi.decodeOptionalObjectInput(
        map['deploymentConfig'],
        EndpointDeploymentConfig.fromMap,
      ),
      endpointConfigName: pulumi.decodeInput(
        map['endpointConfigName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
