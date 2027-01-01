import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/apprunner.dart' as aws_apprunner;
import 'package:pulumi_aws/iam.dart' as aws_iam;

import 'container_repository.dart';

class AwsAppRunnerServiceArgs {
  const AwsAppRunnerServiceArgs({
    required this.imageUri,
    required this.serviceName,
    required this.region,
    required this.repository,
    this.environment,
    this.port = 8080,
    this.tags,
  });

  final pulumi.Input<String> imageUri;
  final pulumi.Input<String> serviceName;
  final pulumi.Input<String> region;
  final AwsContainerRepository repository;
  final pulumi.Input<Map<String, String>>? environment;
  final int port;
  final pulumi.Input<Map<String, String>>? tags;
}

/// Small App Runner adapter for cookbook services.
///
/// The ECR repository is passed in as a separate component so repository
/// bootstrap and service deployment can be composed as two Pulumi updates.
/// The application image itself is supplied as an input.
class AwsAppRunnerService extends pulumi.ComponentResource {
  late final pulumi.Output<String> url;
  late final pulumi.Output<String> repositoryUrl;

  AwsAppRunnerService(
    String name, {
    required AwsAppRunnerServiceArgs args,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:AppRunnerService',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final childOptions = pulumi.CustomResourceOptions(parent: this);
    final repository = args.repository;

    final accessRole = aws_iam.Role(
      '$name-access-role',
      args: aws_iam.RoleArgs(
        assumeRolePolicy: jsonEncode({
          'Version': '2012-10-17',
          'Statement': [
            {
              'Effect': 'Allow',
              'Principal': {'Service': 'build.apprunner.amazonaws.com'},
              'Action': 'sts:AssumeRole',
            },
          ],
        }).output(),
        tags: args.tags,
      ),
      options: childOptions,
    );
    final accessPolicy = aws_iam.RolePolicyAttachment(
      '$name-access-policy',
      args: aws_iam.RolePolicyAttachmentArgs(
        role: accessRole.name,
        policyArn:
            'arn:aws:iam::aws:policy/service-role/AWSAppRunnerServicePolicyForECRAccess'
                .output(),
      ),
      options: childOptions,
    );

    final service = aws_apprunner.Service(
      '$name-service',
      args: aws_apprunner.ServiceArgs(
        serviceName: args.serviceName,
        region: args.region,
        tags: args.tags,
        sourceConfiguration: aws_apprunner.ServiceSourceConfiguration(
          autoDeploymentsEnabled: false.output(),
          authenticationConfiguration:
              aws_apprunner.ServiceSourceConfigurationAuthenticationConfiguration(
                accessRoleArn: accessRole.arn,
              ).output(),
          imageRepository: aws_apprunner.ServiceSourceConfigurationImageRepository(
            imageIdentifier: args.imageUri,
            imageRepositoryType: 'ECR'.output(),
            imageConfiguration:
                aws_apprunner.ServiceSourceConfigurationImageRepositoryImageConfiguration(
                  port: args.port.toString().output(),
                  runtimeEnvironmentVariables: args.environment,
                ).output(),
          ).output(),
        ).output(),
        instanceConfiguration: aws_apprunner.ServiceInstanceConfiguration(
          cpu: '1 vCPU'.output(),
          memory: '2 GB'.output(),
        ).output(),
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [repository.resource, accessPolicy],
      ),
    );

    url = service.serviceUrl;
    repositoryUrl = repository.repositoryUrl;
    registerOutputs({'url': url, 'repositoryUrl': repositoryUrl});
  }
}
