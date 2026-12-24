// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_deployment_config.dart';

/// Input properties used for looking up and filtering Endpoint resources.
class const EndpointState({
  /// ARN assigned by AWS to this endpoint.
  final pulumi.Input<String?>? arn,

  /// The deployment configuration for an endpoint, which contains the desired deployment strategy and rollback configurations. See Deployment Config.
  final pulumi.Input<EndpointDeploymentConfig?>? deploymentConfig,

  /// The name of the endpoint configuration to use.
  final pulumi.Input<String?>? endpointConfigName,

  /// The name of the endpoint. If omitted, the provider will assign a random, unique name.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deploymentConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EndpointDeploymentConfig,
            Map<String, dynamic>
          >(deploymentConfig, (value) => value.toMap()),
      'endpointConfigName': ?endpointConfigName,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deploymentConfig: pulumi.decodeOptionalObjectInput(
        map['deploymentConfig'],
        EndpointDeploymentConfig.fromMap,
      ),
      endpointConfigName: pulumi.decodeOptionalInput(
        map['endpointConfigName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
