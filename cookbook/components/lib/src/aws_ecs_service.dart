import 'dart:convert';

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/ec2.dart' as aws_ec2;
import 'package:pulumi_aws/ecs.dart' as aws_ecs;
import 'package:pulumi_aws/iam.dart' as aws_iam;
import 'package:pulumi_aws/lb.dart' as aws_lb;

import 'container_repository.dart';

class AwsEcsServiceArgs {
  const AwsEcsServiceArgs({
    required this.imageUri,
    required this.serviceName,
    required this.region,
    required this.repository,
    required this.environment,
    this.port = 8080,
    this.tags,
    this.enableBedrock = false,
  });

  final pulumi.Input<String> imageUri;
  final pulumi.Input<String> serviceName;
  final pulumi.Input<String> region;
  final AwsContainerRepository repository;
  final pulumi.Input<Map<String, String>> environment;
  final int port;
  final pulumi.Input<Map<String, String>>? tags;
  final bool enableBedrock;
}

/// Runs a container from ECR on Fargate behind a public Application Load
/// Balancer.
///
/// The component uses the account's default VPC and public subnets. This keeps
/// the cookbook deployable in a fresh AWS account without requiring App Runner
/// service subscription or a separate network stack.
class AwsEcsService extends pulumi.ComponentResource {
  late final pulumi.Output<String> url;
  late final pulumi.Output<String> repositoryUrl;
  late final pulumi.Output<String> serviceSecurityGroupId;

  AwsEcsService(
    String name, {
    required AwsEcsServiceArgs args,
    pulumi.ComponentResourceOptions? options,
  }) : super(
         'cookbook:aws:EcsService',
         name,
         const {},
         options ?? pulumi.ComponentResourceOptions(),
       ) {
    final childOptions = pulumi.CustomResourceOptions(parent: this);
    final vpc = aws_ec2.getVpcOutput(
      aws_ec2.GetVpcArgs(default_: pulumi.Input.output<bool>(true)),
    );
    final vpcId = vpc.apply<String>((value) => value.id ?? '');
    final subnets = aws_ec2.getSubnetsOutput(
      aws_ec2.GetSubnetsArgs(
        region: args.region,
        filters: pulumi.Input.output<List<aws_ec2.GetSubnetsFilter>>([
          aws_ec2.GetSubnetsFilter(
            name: pulumi.Input.output<String>('vpc-id'),
            values: vpcId.apply<List<String>>((id) => [id]),
          ),
          aws_ec2.GetSubnetsFilter(
            name: pulumi.Input.output<String>('map-public-ip-on-launch'),
            values: pulumi.Input.output<List<String>>(['true']),
          ),
        ]),
      ),
    );

    final loadBalancerSecurityGroup = aws_ec2.SecurityGroup(
      '$name-load-balancer-security-group',
      args: aws_ec2.SecurityGroupArgs(
        name: pulumi.Input.output<String>('$name-load-balancer'),
        description: pulumi.Input.output<String>(
          'Public HTTP access for the Lunch Concierge load balancer',
        ),
        vpcId: vpcId,
        region: args.region,
        ingress: [
          aws_ec2.SecurityGroupIngress(
            protocol: pulumi.Input.output<String>('tcp'),
            fromPort: pulumi.Input.output<int>(80),
            toPort: pulumi.Input.output<int>(80),
            cidrBlocks: pulumi.Input.output<List<String>>(['0.0.0.0/0']),
          ),
        ].output(),
        egress: pulumi.Input.output<List<aws_ec2.SecurityGroupEgress>>([
          aws_ec2.SecurityGroupEgress(
            protocol: pulumi.Input.output<String>('-1'),
            fromPort: pulumi.Input.output<int>(0),
            toPort: pulumi.Input.output<int>(0),
            cidrBlocks: pulumi.Input.output<List<String>>(['0.0.0.0/0']),
          ),
        ]),
        tags: args.tags,
      ),
      options: childOptions,
    );

    final serviceSecurityGroup = aws_ec2.SecurityGroup(
      '$name-service-security-group',
      args: aws_ec2.SecurityGroupArgs(
        name: pulumi.Input.output<String>('$name-service'),
        description: pulumi.Input.output<String>(
          'Fargate task access for the Lunch Concierge service',
        ),
        vpcId: vpcId,
        region: args.region,
        ingress: [
          aws_ec2.SecurityGroupIngress(
            protocol: pulumi.Input.output<String>('tcp'),
            fromPort: pulumi.Input.output<int>(args.port),
            toPort: pulumi.Input.output<int>(args.port),
            securityGroups: loadBalancerSecurityGroup.id.apply<List<String>>(
              (id) => [id],
            ),
          ),
        ].output(),
        egress: pulumi.Input.output<List<aws_ec2.SecurityGroupEgress>>([
          aws_ec2.SecurityGroupEgress(
            protocol: pulumi.Input.output<String>('-1'),
            fromPort: pulumi.Input.output<int>(0),
            toPort: pulumi.Input.output<int>(0),
            cidrBlocks: pulumi.Input.output<List<String>>(['0.0.0.0/0']),
          ),
        ]),
        tags: args.tags,
      ),
      options: childOptions,
    );
    serviceSecurityGroupId = serviceSecurityGroup.id;

    final loadBalancer = aws_lb.LoadBalancer(
      '$name-load-balancer',
      args: aws_lb.LoadBalancerArgs(
        name: pulumi.Input.output<String>('$name-lb'),
        loadBalancerType: pulumi.Input.output<String>('application'),
        subnets: subnets.apply<List<String>>(
          (value) => value.ids ?? const <String>[],
        ),
        securityGroups: loadBalancerSecurityGroup.id.apply<List<String>>(
          (id) => [id],
        ),
        region: args.region,
        tags: args.tags,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [loadBalancerSecurityGroup],
      ),
    );

    final targetGroup = aws_lb.TargetGroup(
      '$name-target-group',
      args: aws_lb.TargetGroupArgs(
        name: pulumi.Input.output<String>('$name-target'),
        port: pulumi.Input.output<int>(args.port),
        protocol: pulumi.Input.output<String>('HTTP'),
        targetType: pulumi.Input.output<String>('ip'),
        vpcId: vpcId,
        region: args.region,
        tags: args.tags,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [serviceSecurityGroup],
      ),
    );

    final listener = aws_lb.Listener(
      '$name-listener',
      args: aws_lb.ListenerArgs(
        loadBalancerArn: loadBalancer.arn,
        port: pulumi.Input.output<int>(80),
        protocol: pulumi.Input.output<String>('HTTP'),
        defaultActions:
            pulumi.Input.output<List<aws_lb.ListenerDefaultAction>>([
              aws_lb.ListenerDefaultAction(
                type: pulumi.Input.output<String>('forward'),
                targetGroupArn: targetGroup.arn,
              ),
            ]),
        region: args.region,
        tags: args.tags,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [loadBalancer, targetGroup],
      ),
    );

    final taskExecutionRole = aws_iam.Role(
      '$name-task-execution-role',
      args: aws_iam.RoleArgs(
        name: pulumi.Input.output<String>('$name-task-execution'),
        assumeRolePolicy: jsonEncode({
          'Version': '2012-10-17',
          'Statement': [
            {
              'Effect': 'Allow',
              'Principal': {'Service': 'ecs-tasks.amazonaws.com'},
              'Action': 'sts:AssumeRole',
            },
          ],
        }).output(),
        tags: args.tags,
      ),
      options: childOptions,
    );
    final taskExecutionPolicy = aws_iam.RolePolicyAttachment(
      '$name-task-execution-policy',
      args: aws_iam.RolePolicyAttachmentArgs(
        role: taskExecutionRole.name,
        policyArn:
            'arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy'
                .output(),
      ),
      options: childOptions,
    );

    final taskRole = args.enableBedrock
        ? aws_iam.Role(
            '$name-task-role',
            args: aws_iam.RoleArgs(
              name: pulumi.Input.output<String>('$name-task'),
              assumeRolePolicy: jsonEncode({
                'Version': '2012-10-17',
                'Statement': [
                  {
                    'Effect': 'Allow',
                    'Principal': {'Service': 'ecs-tasks.amazonaws.com'},
                    'Action': 'sts:AssumeRole',
                  },
                ],
              }).output(),
              tags: args.tags,
            ),
            options: childOptions,
          )
        : null;
    final taskBedrockPolicy = taskRole == null
        ? null
        : aws_iam.RolePolicy(
            '$name-task-bedrock-policy',
            args: aws_iam.RolePolicyArgs(
              role: taskRole.name,
              policy: jsonEncode({
                'Version': '2012-10-17',
                'Statement': [
                  {
                    'Effect': 'Allow',
                    'Action': [
                      'bedrock:InvokeModel',
                      'bedrock:InvokeModelWithResponseStream',
                    ],
                    'Resource': '*',
                  },
                ],
              }).output(),
            ),
            options: childOptions,
          );

    final cluster = aws_ecs.Cluster(
      '$name-cluster',
      args: aws_ecs.ClusterArgs(
        name: args.serviceName,
        region: args.region,
        tags: args.tags,
      ),
      options: childOptions,
    );

    final containerDefinitions =
        pulumi.Output.all<dynamic>([
          args.imageUri.output(),
          args.environment.output(),
        ]).apply<String>((values) {
          final environment = (values[1] as Map<String, String>).entries
              .map((entry) => {'name': entry.key, 'value': entry.value})
              .toList();
          return jsonEncode([
            {
              'name': 'app',
              'image': values[0] as String,
              'essential': true,
              'cpu': 512,
              'memory': 1024,
              'environment': environment,
              'portMappings': [
                {
                  'containerPort': args.port,
                  'hostPort': args.port,
                  'protocol': 'tcp',
                },
              ],
            },
          ]);
        });

    final taskDefinition = aws_ecs.TaskDefinition(
      '$name-task-definition',
      args: aws_ecs.TaskDefinitionArgs(
        family: args.serviceName,
        containerDefinitions: containerDefinitions,
        cpu: pulumi.Input.output<String>('512'),
        memory: pulumi.Input.output<String>('1024'),
        networkMode: pulumi.Input.output<String>('awsvpc'),
        requiresCompatibilities: pulumi.Input.output<List<String>>(['FARGATE']),
        executionRoleArn: taskExecutionRole.arn,
        taskRoleArn: taskRole?.arn,
        region: args.region,
        tags: args.tags,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [
          taskExecutionPolicy,
          ?taskBedrockPolicy,
          args.repository.resource,
        ],
      ),
    );

    aws_ecs.Service(
      '$name-service',
      args: aws_ecs.ServiceArgs(
        name: args.serviceName,
        cluster: cluster.arn,
        taskDefinition: taskDefinition.arn,
        desiredCount: pulumi.Input.output<int>(1),
        launchType: pulumi.Input.output<String>('FARGATE'),
        platformVersion: pulumi.Input.output<String>('LATEST'),
        waitForSteadyState: pulumi.Input.output<bool>(true),
        region: args.region,
        networkConfiguration:
            pulumi.Input.output<aws_ecs.ServiceNetworkConfiguration>(
              aws_ecs.ServiceNetworkConfiguration(
                assignPublicIp: pulumi.Input.output<bool>(true),
                securityGroups: serviceSecurityGroup.id.apply<List<String>>(
                  (id) => [id],
                ),
                subnets: subnets.apply<List<String>>(
                  (value) => value.ids ?? const <String>[],
                ),
              ),
            ),
        loadBalancers: pulumi.Input.output<List<aws_ecs.ServiceLoadBalancer>>([
          aws_ecs.ServiceLoadBalancer(
            containerName: pulumi.Input.output<String>('app'),
            containerPort: pulumi.Input.output<int>(args.port),
            targetGroupArn: targetGroup.arn,
          ),
        ]),
        tags: args.tags,
      ),
      options: pulumi.CustomResourceOptions(
        parent: this,
        dependsOn: [
          listener,
          taskDefinition,
          serviceSecurityGroup,
          targetGroup,
        ],
      ),
    );

    url = loadBalancer.dnsName.apply((dnsName) => 'http://$dnsName');
    repositoryUrl = args.repository.repositoryUrl;
    registerOutputs({
      'url': url,
      'repositoryUrl': repositoryUrl,
      'serviceSecurityGroupId': serviceSecurityGroupId,
    });
  }
}
