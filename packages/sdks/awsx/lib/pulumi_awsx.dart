// ignore_for_file: non_constant_identifier_names

import 'package:pulumi_awsx/awsx.dart' as module_awsx;
import 'package:pulumi_awsx/cloudtrail.dart' as module_cloudtrail;
import 'package:pulumi_awsx/ec2.dart' as module_ec2;
import 'package:pulumi_awsx/ecr.dart' as module_ecr;
import 'package:pulumi_awsx/ecs.dart' as module_ecs;
import 'package:pulumi_awsx/lambda.dart' as module_lambda;
import 'package:pulumi_awsx/lb.dart' as module_lb;
import 'package:pulumi_awsx/providers.dart' as module_providers;

final awsx = _AwsxModuleNamespace();
final cloudtrail = _CloudtrailModuleNamespace();
final ec2 = _Ec2ModuleNamespace();
final ecr = _EcrModuleNamespace();
final ecs = _EcsModuleNamespace();
final lambda = _LambdaModuleNamespace();
final lb = _LbModuleNamespace();
final providers = _ProvidersModuleNamespace();

class _AwsxModuleNamespace {
  _AwsxModuleNamespace();
  final Bucket = module_awsx.Bucket.new;
  final BucketArgs = module_awsx.Bucket.new;
  final DefaultBucket = module_awsx.DefaultBucket.new;
  final DefaultBucketArgs = module_awsx.DefaultBucket.new;
  final DefaultLogGroup = module_awsx.DefaultLogGroup.new;
  final DefaultLogGroupArgs = module_awsx.DefaultLogGroup.new;
  final DefaultRoleWithPolicy = module_awsx.DefaultRoleWithPolicy.new;
  final DefaultRoleWithPolicyArgs = module_awsx.DefaultRoleWithPolicy.new;
  final DefaultSecurityGroup = module_awsx.DefaultSecurityGroup.new;
  final DefaultSecurityGroupArgs = module_awsx.DefaultSecurityGroup.new;
  final ExistingBucket = module_awsx.ExistingBucket.new;
  final ExistingBucketArgs = module_awsx.ExistingBucket.new;
  final ExistingLogGroup = module_awsx.ExistingLogGroup.new;
  final ExistingLogGroupArgs = module_awsx.ExistingLogGroup.new;
  final LogGroup = module_awsx.LogGroup.new;
  final LogGroupArgs = module_awsx.LogGroup.new;
  final OptionalLogGroup = module_awsx.OptionalLogGroup.new;
  final OptionalLogGroupArgs = module_awsx.OptionalLogGroup.new;
  final RequiredBucket = module_awsx.RequiredBucket.new;
  final RequiredBucketArgs = module_awsx.RequiredBucket.new;
  final RequiredLogGroup = module_awsx.RequiredLogGroup.new;
  final RequiredLogGroupArgs = module_awsx.RequiredLogGroup.new;
  final RoleWithPolicy = module_awsx.RoleWithPolicy.new;
  final RoleWithPolicyArgs = module_awsx.RoleWithPolicy.new;
  final SecurityGroup = module_awsx.SecurityGroup.new;
  final SecurityGroupArgs = module_awsx.SecurityGroup.new;
}

class _CloudtrailModuleNamespace {
  _CloudtrailModuleNamespace();
  final LogGroup = module_cloudtrail.LogGroup.new;
  final LogGroupArgs = module_cloudtrail.LogGroup.new;
  final Trail = module_cloudtrail.Trail.new;
  final TrailArgs = module_cloudtrail.TrailArgs.new;
}

class _Ec2ModuleNamespace {
  _Ec2ModuleNamespace();
  final DefaultVpc = module_ec2.DefaultVpc.new;
  final GetDefaultVpcResult = module_ec2.GetDefaultVpcResult.new;
  final GetDefaultVpcResultArgs = module_ec2.GetDefaultVpcResult.new;
  final NatGatewayConfiguration = module_ec2.NatGatewayConfiguration.new;
  final NatGatewayConfigurationArgs = module_ec2.NatGatewayConfiguration.new;
  final NatGatewayStrategy = module_ec2.NatGatewayStrategy.values;
  final ResolvedSubnetSpec = module_ec2.ResolvedSubnetSpec.new;
  final ResolvedSubnetSpecArgs = module_ec2.ResolvedSubnetSpec.new;
  final SubnetAllocationStrategy = module_ec2.SubnetAllocationStrategy.values;
  final SubnetNameTagStrategy = module_ec2.SubnetNameTagStrategy.values;
  final SubnetSpec = module_ec2.SubnetSpec.new;
  final SubnetSpecArgs = module_ec2.SubnetSpec.new;
  final SubnetType = module_ec2.SubnetType.values;
  final Vpc = module_ec2.Vpc.new;
  final VpcArgs = module_ec2.VpcArgs.new;
  final VpcEndpointSpec = module_ec2.VpcEndpointSpec.new;
  final VpcEndpointSpecArgs = module_ec2.VpcEndpointSpec.new;
  final VpcEndpointStrategy = module_ec2.VpcEndpointStrategy.values;
  final getDefaultVpc = module_ec2.getDefaultVpc;
  final getDefaultVpcOutput = module_ec2.getDefaultVpcOutput;
}

class _EcrModuleNamespace {
  _EcrModuleNamespace();
  final BuilderVersion = module_ecr.BuilderVersion.values;
  final DockerBuild = module_ecr.DockerBuild.new;
  final DockerBuildArgs = module_ecr.DockerBuild.new;
  final Image = module_ecr.Image.new;
  final ImageArgs = module_ecr.ImageArgs.new;
  final LifecyclePolicy = module_ecr.LifecyclePolicy.new;
  final LifecyclePolicyArgs = module_ecr.LifecyclePolicy.new;
  final LifecyclePolicyRule = module_ecr.LifecyclePolicyRule.new;
  final LifecyclePolicyRuleArgs = module_ecr.LifecyclePolicyRule.new;
  final LifecycleTagStatus = module_ecr.LifecycleTagStatus.values;
  final RegistryImage = module_ecr.RegistryImage.new;
  final RegistryImageArgs = module_ecr.RegistryImageArgs.new;
  final Repository = module_ecr.Repository.new;
  final RepositoryArgs = module_ecr.RepositoryArgs.new;
}

class _EcsModuleNamespace {
  _EcsModuleNamespace();
  final ApplicationLoadBalancerAttachment =
      module_ecs.ApplicationLoadBalancerAttachment.new;
  final ApplicationLoadBalancerAttachmentArgs =
      module_ecs.ApplicationLoadBalancerAttachment.new;
  final ApplicationProtocol = module_ecs.ApplicationProtocol.values;
  final ApplicationProtocolVersion =
      module_ecs.ApplicationProtocolVersion.values;
  final AvailabilityZoneRebalancing =
      module_ecs.AvailabilityZoneRebalancing.values;
  final AwsvpcPortMapping = module_ecs.AwsvpcPortMapping.new;
  final AwsvpcPortMappingArgs = module_ecs.AwsvpcPortMapping.new;
  final BlueGreenDeploymentStrategy =
      module_ecs.BlueGreenDeploymentStrategy.new;
  final BlueGreenDeploymentStrategyArgs =
      module_ecs.BlueGreenDeploymentStrategy.new;
  final CanaryDeploymentStrategy = module_ecs.CanaryDeploymentStrategy.new;
  final CanaryDeploymentStrategyArgs = module_ecs.CanaryDeploymentStrategy.new;
  final CapacityAllocation = module_ecs.CapacityAllocation.new;
  final CapacityAllocationArgs = module_ecs.CapacityAllocation.new;
  final CloudWatchLogging = module_ecs.CloudWatchLogging.new;
  final CloudWatchLoggingArgs = module_ecs.CloudWatchLogging.new;
  final ContainerDefinition = module_ecs.ContainerDefinition.new;
  final ContainerDefinitionArgs = module_ecs.ContainerDefinition.new;
  final ContainerDependency = module_ecs.ContainerDependency.new;
  final ContainerDependencyArgs = module_ecs.ContainerDependency.new;
  final ContainerDependencyCondition =
      module_ecs.ContainerDependencyCondition.values;
  final ContainerHealthCheck = module_ecs.ContainerHealthCheck.new;
  final ContainerHealthCheckArgs = module_ecs.ContainerHealthCheck.new;
  final ContainerLogging = module_ecs.ContainerLogging.new;
  final ContainerLoggingArgs = module_ecs.ContainerLogging.new;
  final ContainerPortRange = module_ecs.ContainerPortRange.new;
  final ContainerPortRangeArgs = module_ecs.ContainerPortRange.new;
  final CpuArchitecture = module_ecs.CpuArchitecture.values;
  final DeploymentFailureAction = module_ecs.DeploymentFailureAction.values;
  final EC2Service = module_ecs.EC2Service.new;
  final EC2ServiceArgs = module_ecs.EC2ServiceArgs.new;
  final EC2ServiceTaskDefinition = module_ecs.EC2ServiceTaskDefinition.new;
  final EC2ServiceTaskDefinitionArgs = module_ecs.EC2ServiceTaskDefinition.new;
  final EC2TaskDefinition = module_ecs.EC2TaskDefinition.new;
  final EC2TaskDefinitionArgs = module_ecs.EC2TaskDefinitionArgs.new;
  final EnvironmentFile = module_ecs.EnvironmentFile.new;
  final EnvironmentFileArgs = module_ecs.EnvironmentFile.new;
  final EnvironmentVariable = module_ecs.EnvironmentVariable.new;
  final EnvironmentVariableArgs = module_ecs.EnvironmentVariable.new;
  final FargateCredentialSpec = module_ecs.FargateCredentialSpec.new;
  final FargateCredentialSpecArgs = module_ecs.FargateCredentialSpec.new;
  final FargateCredentialSpecConfig =
      module_ecs.FargateCredentialSpecConfig.new;
  final FargateCredentialSpecConfigArgs =
      module_ecs.FargateCredentialSpecConfig.new;
  final FargateService = module_ecs.FargateService.new;
  final FargateServiceArgs = module_ecs.FargateServiceArgs.new;
  final FargateServiceCapacity = module_ecs.FargateServiceCapacity.new;
  final FargateServiceCapacityArgs = module_ecs.FargateServiceCapacity.new;
  final FargateServiceTaskDefinition =
      module_ecs.FargateServiceTaskDefinition.new;
  final FargateServiceTaskDefinitionArgs =
      module_ecs.FargateServiceTaskDefinition.new;
  final FargateTaskDefinition = module_ecs.FargateTaskDefinition.new;
  final FargateTaskDefinitionArgs = module_ecs.FargateTaskDefinitionArgs.new;
  final HeaderCondition = module_ecs.HeaderCondition.new;
  final HeaderConditionArgs = module_ecs.HeaderCondition.new;
  final KernelCapabilities = module_ecs.KernelCapabilities.new;
  final KernelCapabilitiesArgs = module_ecs.KernelCapabilities.new;
  final LinearDeploymentStrategy = module_ecs.LinearDeploymentStrategy.new;
  final LinearDeploymentStrategyArgs = module_ecs.LinearDeploymentStrategy.new;
  final LinuxParameters = module_ecs.LinuxParameters.new;
  final LinuxParametersArgs = module_ecs.LinuxParameters.new;
  final ListenerConditions = module_ecs.ListenerConditions.new;
  final ListenerConditionsArgs = module_ecs.ListenerConditions.new;
  final LogDeliveryMode = module_ecs.LogDeliveryMode.values;
  final PauseTimeoutAction = module_ecs.PauseTimeoutAction.values;
  final PortMappingAppProtocol = module_ecs.PortMappingAppProtocol.values;
  final PortMappingProtocol = module_ecs.PortMappingProtocol.values;
  final ProgressiveLambdaHook = module_ecs.ProgressiveLambdaHook.new;
  final ProgressiveLambdaHookArgs = module_ecs.ProgressiveLambdaHook.new;
  final ProgressiveLambdaLifecycleStage =
      module_ecs.ProgressiveLambdaLifecycleStage.values;
  final ProgressivePauseHook = module_ecs.ProgressivePauseHook.new;
  final ProgressivePauseHookArgs = module_ecs.ProgressivePauseHook.new;
  final ProgressivePauseLifecycleStage =
      module_ecs.ProgressivePauseLifecycleStage.values;
  final PropagateTags = module_ecs.PropagateTags.values;
  final QueryStringCondition = module_ecs.QueryStringCondition.new;
  final QueryStringConditionArgs = module_ecs.QueryStringCondition.new;
  final RollingDeploymentStrategy = module_ecs.RollingDeploymentStrategy.new;
  final RollingDeploymentStrategyArgs =
      module_ecs.RollingDeploymentStrategy.new;
  final RollingLambdaHook = module_ecs.RollingLambdaHook.new;
  final RollingLambdaHookArgs = module_ecs.RollingLambdaHook.new;
  final RollingPauseHook = module_ecs.RollingPauseHook.new;
  final RollingPauseHookArgs = module_ecs.RollingPauseHook.new;
  final SecretsManagerSecret = module_ecs.SecretsManagerSecret.new;
  final SecretsManagerSecretArgs = module_ecs.SecretsManagerSecret.new;
  final Service = module_ecs.Service.new;
  final ServiceArgs = module_ecs.ServiceArgs.new;
  final ServiceCapacity = module_ecs.ServiceCapacity.new;
  final ServiceCapacityArgs = module_ecs.ServiceCapacity.new;
  final ServiceCapacityProvider = module_ecs.ServiceCapacityProvider.new;
  final ServiceCapacityProviderArgs = module_ecs.ServiceCapacityProvider.new;
  final ServiceDeploymentStrategy = module_ecs.ServiceDeploymentStrategy.new;
  final ServiceDeploymentStrategyArgs =
      module_ecs.ServiceDeploymentStrategy.new;
  final ServiceLoadBalancerAttachment =
      module_ecs.ServiceLoadBalancerAttachment.new;
  final ServiceLoadBalancerAttachmentArgs =
      module_ecs.ServiceLoadBalancerAttachment.new;
  final StringMatch = module_ecs.StringMatch.new;
  final StringMatchArgs = module_ecs.StringMatch.new;
  final SystemControl = module_ecs.SystemControl.new;
  final SystemControlArgs = module_ecs.SystemControl.new;
  final TargetGroupHealthCheck = module_ecs.TargetGroupHealthCheck.new;
  final TargetGroupHealthCheckArgs = module_ecs.TargetGroupHealthCheck.new;
  final TaskCompatibility = module_ecs.TaskCompatibility.values;
  final TaskDefinition = module_ecs.TaskDefinition.new;
  final TaskDefinitionArgs = module_ecs.TaskDefinitionArgs.new;
  final TaskDefinitionContainerDefinition =
      module_ecs.TaskDefinitionContainerDefinition.new;
  final TaskDefinitionContainerDefinitionArgs =
      module_ecs.TaskDefinitionContainerDefinition.new;
  final TaskDefinitionContainerDependency =
      module_ecs.TaskDefinitionContainerDependency.new;
  final TaskDefinitionContainerDependencyArgs =
      module_ecs.TaskDefinitionContainerDependency.new;
  final TaskDefinitionDevice = module_ecs.TaskDefinitionDevice.new;
  final TaskDefinitionDeviceArgs = module_ecs.TaskDefinitionDevice.new;
  final TaskDefinitionEnvironmentFile =
      module_ecs.TaskDefinitionEnvironmentFile.new;
  final TaskDefinitionEnvironmentFileArgs =
      module_ecs.TaskDefinitionEnvironmentFile.new;
  final TaskDefinitionFirelensConfiguration =
      module_ecs.TaskDefinitionFirelensConfiguration.new;
  final TaskDefinitionFirelensConfigurationArgs =
      module_ecs.TaskDefinitionFirelensConfiguration.new;
  final TaskDefinitionHealthCheck = module_ecs.TaskDefinitionHealthCheck.new;
  final TaskDefinitionHealthCheckArgs =
      module_ecs.TaskDefinitionHealthCheck.new;
  final TaskDefinitionHostEntry = module_ecs.TaskDefinitionHostEntry.new;
  final TaskDefinitionHostEntryArgs = module_ecs.TaskDefinitionHostEntry.new;
  final TaskDefinitionKernelCapabilities =
      module_ecs.TaskDefinitionKernelCapabilities.new;
  final TaskDefinitionKernelCapabilitiesArgs =
      module_ecs.TaskDefinitionKernelCapabilities.new;
  final TaskDefinitionKeyValuePair = module_ecs.TaskDefinitionKeyValuePair.new;
  final TaskDefinitionKeyValuePairArgs =
      module_ecs.TaskDefinitionKeyValuePair.new;
  final TaskDefinitionLinuxParameters =
      module_ecs.TaskDefinitionLinuxParameters.new;
  final TaskDefinitionLinuxParametersArgs =
      module_ecs.TaskDefinitionLinuxParameters.new;
  final TaskDefinitionLogConfiguration =
      module_ecs.TaskDefinitionLogConfiguration.new;
  final TaskDefinitionLogConfigurationArgs =
      module_ecs.TaskDefinitionLogConfiguration.new;
  final TaskDefinitionMountPoint = module_ecs.TaskDefinitionMountPoint.new;
  final TaskDefinitionMountPointArgs = module_ecs.TaskDefinitionMountPoint.new;
  final TaskDefinitionPortMapping = module_ecs.TaskDefinitionPortMapping.new;
  final TaskDefinitionPortMappingAppProtocol =
      module_ecs.TaskDefinitionPortMappingAppProtocol.values;
  final TaskDefinitionPortMappingArgs =
      module_ecs.TaskDefinitionPortMapping.new;
  final TaskDefinitionRepositoryCredentials =
      module_ecs.TaskDefinitionRepositoryCredentials.new;
  final TaskDefinitionRepositoryCredentialsArgs =
      module_ecs.TaskDefinitionRepositoryCredentials.new;
  final TaskDefinitionResourceRequirement =
      module_ecs.TaskDefinitionResourceRequirement.new;
  final TaskDefinitionResourceRequirementArgs =
      module_ecs.TaskDefinitionResourceRequirement.new;
  final TaskDefinitionSecret = module_ecs.TaskDefinitionSecret.new;
  final TaskDefinitionSecretArgs = module_ecs.TaskDefinitionSecret.new;
  final TaskDefinitionSystemControl =
      module_ecs.TaskDefinitionSystemControl.new;
  final TaskDefinitionSystemControlArgs =
      module_ecs.TaskDefinitionSystemControl.new;
  final TaskDefinitionTmpfs = module_ecs.TaskDefinitionTmpfs.new;
  final TaskDefinitionTmpfsArgs = module_ecs.TaskDefinitionTmpfs.new;
  final TaskDefinitionUlimit = module_ecs.TaskDefinitionUlimit.new;
  final TaskDefinitionUlimitArgs = module_ecs.TaskDefinitionUlimit.new;
  final TaskDefinitionVolumeFrom = module_ecs.TaskDefinitionVolumeFrom.new;
  final TaskDefinitionVolumeFromArgs = module_ecs.TaskDefinitionVolumeFrom.new;
  final TestTraffic = module_ecs.TestTraffic.new;
  final TestTrafficArgs = module_ecs.TestTraffic.new;
  final Ulimit = module_ecs.Ulimit.new;
  final UlimitArgs = module_ecs.Ulimit.new;
  final UlimitName = module_ecs.UlimitName.values;
  final VolumeFrom = module_ecs.VolumeFrom.new;
  final VolumeFromArgs = module_ecs.VolumeFrom.new;
}

class _LambdaModuleNamespace {
  _LambdaModuleNamespace();
  final WebFunction = module_lambda.WebFunction.new;
  final WebFunctionArgs = module_lambda.WebFunctionArgs.new;
  final WebFunctionAuthType = module_lambda.WebFunctionAuthType.values;
  final WebFunctionCode = module_lambda.WebFunctionCode.new;
  final WebFunctionCodeArgs = module_lambda.WebFunctionCode.new;
  final WebFunctionEndpoint = module_lambda.WebFunctionEndpoint.new;
  final WebFunctionEndpointArgs = module_lambda.WebFunctionEndpointArgs.new;
  final WebFunctionEndpointType = module_lambda.WebFunctionEndpointType.values;
  final WebFunctionRevisionWeight = module_lambda.WebFunctionRevisionWeight.new;
  final WebFunctionRevisionWeightArgs =
      module_lambda.WebFunctionRevisionWeight.new;
  final WebFunctionRuntime = module_lambda.WebFunctionRuntime.values;
}

class _LbModuleNamespace {
  _LbModuleNamespace();
  final ApplicationLoadBalancer = module_lb.ApplicationLoadBalancer.new;
  final ApplicationLoadBalancerArgs = module_lb.ApplicationLoadBalancerArgs.new;
  final Listener = module_lb.Listener.new;
  final ListenerArgs = module_lb.Listener.new;
  final NetworkLoadBalancer = module_lb.NetworkLoadBalancer.new;
  final NetworkLoadBalancerArgs = module_lb.NetworkLoadBalancerArgs.new;
  final TargetGroup = module_lb.TargetGroup.new;
  final TargetGroupArgs = module_lb.TargetGroup.new;
  final TargetGroupAttachment = module_lb.TargetGroupAttachment.new;
  final TargetGroupAttachmentArgs = module_lb.TargetGroupAttachmentArgs.new;
}

class _ProvidersModuleNamespace {
  _ProvidersModuleNamespace();
  final Awsx = module_providers.ProviderProvider.new;
}
