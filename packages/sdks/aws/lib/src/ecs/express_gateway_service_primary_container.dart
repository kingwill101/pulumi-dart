// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'express_gateway_service_primary_container_aws_logs_configuration.dart';
import 'express_gateway_service_primary_container_environment.dart';
import 'express_gateway_service_primary_container_repository_credentials.dart';
import 'express_gateway_service_primary_container_secret.dart';

class const ExpressGatewayServicePrimaryContainer({
  /// CloudWatch Logs configuration for the container. See `awsLogsConfiguration` Block below.
  final pulumi.Input<
    List<ExpressGatewayServicePrimaryContainerAwsLogsConfiguration>?
  >?
  awsLogsConfigurations,

  /// Command to run in the container. Overrides the default command from the Docker image.
  final pulumi.Input<List<String>?>? commands,

  /// Port on which the container listens for connections. Defaults to `80`.
  final pulumi.Input<int?>? containerPort,
  final pulumi.Input<List<ExpressGatewayServicePrimaryContainerEnvironment>?>?
  environments,

  /// Docker image to use for the container.
  required final pulumi.Input<String> image,
  final pulumi.Input<
    ExpressGatewayServicePrimaryContainerRepositoryCredentials?
  >?
  repositoryCredentials,
  final pulumi.Input<List<ExpressGatewayServicePrimaryContainerSecret>?>?
  secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsLogsConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressGatewayServicePrimaryContainerAwsLogsConfiguration>,
            List<Map<String, dynamic>>
          >(
            awsLogsConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressGatewayServicePrimaryContainerAwsLogsConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commands': ?commands,
      'containerPort': ?containerPort,
      'environments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressGatewayServicePrimaryContainerEnvironment>,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressGatewayServicePrimaryContainerEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'repositoryCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ExpressGatewayServicePrimaryContainerRepositoryCredentials,
            Map<String, dynamic>
          >(repositoryCredentials, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<ExpressGatewayServicePrimaryContainerSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  ExpressGatewayServicePrimaryContainerSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsLogsConfigurations: pulumi.decodeOptionalInput(
        map['awsLogsConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServicePrimaryContainerAwsLogsConfiguration.fromMap,
        ),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerPort: pulumi.decodeOptionalInput(
        map['containerPort'],
        pulumi.decodeInt,
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServicePrimaryContainerEnvironment.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      repositoryCredentials: pulumi.decodeOptionalObjectInput(
        map['repositoryCredentials'],
        ExpressGatewayServicePrimaryContainerRepositoryCredentials.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          ExpressGatewayServicePrimaryContainerSecret.fromMap,
        ),
      ),
    );
  }
}
