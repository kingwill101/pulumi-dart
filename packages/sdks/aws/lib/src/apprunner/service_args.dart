// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_encryption_configuration.dart';
import 'service_health_check_configuration.dart';
import 'service_instance_configuration.dart';
import 'service_network_configuration.dart';
import 'service_observability_configuration.dart';
import 'service_source_configuration.dart';

/// {@template pulumi_apprunner_service_service_args_doc}
/// The set of arguments for Service.
/// {@endtemplate}
/// {@macro pulumi_apprunner_service_service_args_doc}
class const ServiceArgs({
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

  /// Name of the service.
  required final pulumi.Input<String> serviceName,

  /// Source to deploy to the App Runner service. Can be a code or an image repository. See `sourceConfiguration` below.
  required final pulumi.Input<ServiceSourceConfiguration> sourceConfiguration,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'serviceName': serviceName,
      'sourceConfiguration':
          pulumi.Input.mapInputValue<
            ServiceSourceConfiguration,
            Map<String, dynamic>
          >(sourceConfiguration, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sourceConfiguration: pulumi.decodeObjectInput(
        map['sourceConfiguration'],
        ServiceSourceConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
