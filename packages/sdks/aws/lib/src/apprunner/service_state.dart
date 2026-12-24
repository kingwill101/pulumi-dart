// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_encryption_configuration.dart';
import 'service_health_check_configuration.dart';
import 'service_instance_configuration.dart';
import 'service_network_configuration.dart';
import 'service_observability_configuration.dart';
import 'service_source_configuration.dart';

/// Input properties used for looking up and filtering Service resources.
class const ServiceState({
  /// ARN of the App Runner service.
  final pulumi.Input<String?>? arn,

  /// ARN of an App Runner automatic scaling configuration resource that you want to associate with your service. If not provided, App Runner associates the latest revision of a default auto scaling configuration.
  final pulumi.Input<String?>? autoScalingConfigurationArn,

  /// Custom encryption key that App Runner uses to encrypt the copy of your source repository that it maintains and your service logs. By default, App Runner uses an AWS managed CMK. See `encryptionConfiguration` below.
  final pulumi.Input<ServiceEncryptionConfiguration?>? encryptionConfiguration,

  /// Settings of the health check that AWS App Runner performs to monitor the health of your service. See `healthCheckConfiguration` below.
  final pulumi.Input<ServiceHealthCheckConfiguration?>?
  healthCheckConfiguration,

  /// Runtime configuration of instances (scaling units) of the App Runner service. See `instanceConfiguration` below.
  final pulumi.Input<ServiceInstanceConfiguration?>? instanceConfiguration,

  /// Configuration settings related to network traffic of the web application that the App Runner service runs. See `networkConfiguration` below.
  final pulumi.Input<ServiceNetworkConfiguration?>? networkConfiguration,

  /// Observability configuration of your service. See `observabilityConfiguration` below.
  final pulumi.Input<ServiceObservabilityConfiguration?>?
  observabilityConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Alphanumeric ID that App Runner generated for this service. Unique within the AWS Region.
  final pulumi.Input<String?>? serviceId,

  /// Name of the service.
  final pulumi.Input<String?>? serviceName,

  /// Subdomain URL that App Runner generated for this service. You can use this URL to access your service web application.
  final pulumi.Input<String?>? serviceUrl,

  /// Source to deploy to the App Runner service. Can be a code or an image repository. See `sourceConfiguration` below.
  final pulumi.Input<ServiceSourceConfiguration?>? sourceConfiguration,

  /// Current state of the App Runner service.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'autoScalingConfigurationArn': ?autoScalingConfigurationArn,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'healthCheckConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceHealthCheckConfiguration,
            Map<String, dynamic>
          >(healthCheckConfiguration, (value) => value.toMap()),
      'instanceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceInstanceConfiguration,
            Map<String, dynamic>
          >(instanceConfiguration, (value) => value.toMap()),
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'observabilityConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceObservabilityConfiguration,
            Map<String, dynamic>
          >(observabilityConfiguration, (value) => value.toMap()),
      'region': ?region,
      'serviceId': ?serviceId,
      'serviceName': ?serviceName,
      'serviceUrl': ?serviceUrl,
      'sourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceSourceConfiguration,
            Map<String, dynamic>
          >(sourceConfiguration, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoScalingConfigurationArn: pulumi.decodeOptionalInput(
        map['autoScalingConfigurationArn'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        ServiceEncryptionConfiguration.fromMap,
      ),
      healthCheckConfiguration: pulumi.decodeOptionalObjectInput(
        map['healthCheckConfiguration'],
        ServiceHealthCheckConfiguration.fromMap,
      ),
      instanceConfiguration: pulumi.decodeOptionalObjectInput(
        map['instanceConfiguration'],
        ServiceInstanceConfiguration.fromMap,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        ServiceNetworkConfiguration.fromMap,
      ),
      observabilityConfiguration: pulumi.decodeOptionalObjectInput(
        map['observabilityConfiguration'],
        ServiceObservabilityConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      serviceUrl: pulumi.decodeOptionalInput(
        map['serviceUrl'],
        pulumi.decodeString,
      ),
      sourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceConfiguration'],
        ServiceSourceConfiguration.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
