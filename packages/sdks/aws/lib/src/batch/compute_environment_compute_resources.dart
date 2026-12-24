// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_environment_compute_resources_ec2_configuration.dart';
import 'compute_environment_compute_resources_launch_template.dart';

class const ComputeEnvironmentComputeResources({
  /// Allocation strategy to use for the compute resource in case not enough instances of the best fitting instance type can be allocated. For valid values, refer to the [AWS documentation](https://docs.aws.amazon.com/batch/latest/APIReference/API_ComputeResource.html#Batch-Type-ComputeResource-allocationStrategy). Defaults to `BEST_FIT`. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<String?>? allocationStrategy,

  /// Integer of maximum percentage that a Spot Instance price can be when compared with the On-Demand price for that instance type before instances are launched. For example, if your bid percentage is 20% (`20`), then the Spot price must be below 20% of the current On-Demand price for that EC2 instance. If you leave this field empty, the default value is 100% of the On-Demand price. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<int?>? bidPercentage,

  /// Desired number of EC2 vCPUS in the compute environment. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<int?>? desiredVcpus,

  /// Provides information used to select AMIs for EC2 instances in the compute environment. If Ec2Configuration isn't specified, the default is ECS_AL2. This parameter isn't applicable to jobs that are running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<List<ComputeEnvironmentComputeResourcesEc2Configuration>?>?
  ec2Configurations,

  /// EC2 key pair that is used for instances launched in the compute environment. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<String?>? ec2KeyPair,

  /// AMI ID used for instances launched in the compute environment. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified. (Deprecated, use `ec2Configuration` `imageIdOverride` instead)
  final pulumi.Input<String?>? imageId,

  /// Amazon ECS instance role applied to Amazon EC2 instances in a compute environment. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<String?>? instanceRole,

  /// List of instance types that may be launched. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<List<String>?>? instanceTypes,

  /// Launch template to use for your compute resources. See details below. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<ComputeEnvironmentComputeResourcesLaunchTemplate?>?
  launchTemplate,

  /// Maximum number of EC2 vCPUs that an environment can reach.
  required final pulumi.Input<int> maxVcpus,

  /// Minimum number of EC2 vCPUs that an environment should maintain. For `EC2` or `SPOT` compute environments, if the parameter is not explicitly defined, a `0` default value will be set. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<int?>? minVcpus,

  /// Amazon EC2 placement group to associate with your compute resources.
  final pulumi.Input<String?>? placementGroup,

  /// List of EC2 security group that are associated with instances launched in the compute environment. This parameter is required for Fargate compute environments.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// ARN of the Amazon EC2 Spot Fleet IAM role applied to a SPOT compute environment. This parameter is required for SPOT compute environments. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<String?>? spotIamFleetRole,

  /// List of VPC subnets into which the compute resources are launched.
  required final pulumi.Input<List<String>> subnets,

  /// Key-value pair tags to be applied to resources that are launched in the compute environment. This parameter isn't applicable to jobs running on Fargate resources, and shouldn't be specified.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Type of compute environment. Valid items are `EC2`, `SPOT`, `FARGATE` or `FARGATE_SPOT`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationStrategy': ?allocationStrategy,
      'bidPercentage': ?bidPercentage,
      'desiredVcpus': ?desiredVcpus,
      'ec2Configurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComputeEnvironmentComputeResourcesEc2Configuration>,
            List<Map<String, dynamic>>
          >(
            ec2Configurations,
            (value) =>
                pulumi.Input.encodeList<
                  ComputeEnvironmentComputeResourcesEc2Configuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ec2KeyPair': ?ec2KeyPair,
      'imageId': ?imageId,
      'instanceRole': ?instanceRole,
      'instanceTypes': ?instanceTypes,
      'launchTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeEnvironmentComputeResourcesLaunchTemplate,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
      'maxVcpus': maxVcpus,
      'minVcpus': ?minVcpus,
      'placementGroup': ?placementGroup,
      'securityGroupIds': ?securityGroupIds,
      'spotIamFleetRole': ?spotIamFleetRole,
      'subnets': subnets,
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationStrategy: pulumi.decodeOptionalInput(
        map['allocationStrategy'],
        pulumi.decodeString,
      ),
      bidPercentage: pulumi.decodeOptionalInput(
        map['bidPercentage'],
        pulumi.decodeInt,
      ),
      desiredVcpus: pulumi.decodeOptionalInput(
        map['desiredVcpus'],
        pulumi.decodeInt,
      ),
      ec2Configurations: pulumi.decodeOptionalInput(
        map['ec2Configurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ComputeEnvironmentComputeResourcesEc2Configuration.fromMap,
        ),
      ),
      ec2KeyPair: pulumi.decodeOptionalInput(
        map['ec2KeyPair'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      instanceRole: pulumi.decodeOptionalInput(
        map['instanceRole'],
        pulumi.decodeString,
      ),
      instanceTypes: pulumi.decodeOptionalInput(
        map['instanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      launchTemplate: pulumi.decodeOptionalObjectInput(
        map['launchTemplate'],
        ComputeEnvironmentComputeResourcesLaunchTemplate.fromMap,
      ),
      maxVcpus: pulumi.decodeInput(map['maxVcpus'], pulumi.decodeInt),
      minVcpus: pulumi.decodeOptionalInput(map['minVcpus'], pulumi.decodeInt),
      placementGroup: pulumi.decodeOptionalInput(
        map['placementGroup'],
        pulumi.decodeString,
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      spotIamFleetRole: pulumi.decodeOptionalInput(
        map['spotIamFleetRole'],
        pulumi.decodeString,
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
