// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloud9_environment_ec2_environment_ec2_args_doc}
/// The set of arguments for EnvironmentEC2.
/// {@endtemplate}
/// {@macro pulumi_cloud9_environment_ec2_environment_ec2_args_doc}
class const EnvironmentEC2Args({
  /// The number of minutes until the running instance is shut down after the environment has last been used.
  final pulumi.Input<int?>? automaticStopTimeMinutes,

  /// The connection type used for connecting to an Amazon EC2 environment. Valid values are `CONNECT_SSH` and `CONNECT_SSM`. For more information please refer [AWS documentation for Cloud9](https://docs.aws.amazon.com/cloud9/latest/user-guide/ec2-ssm.html).
  final pulumi.Input<String?>? connectionType,

  /// The description of the environment.
  final pulumi.Input<String?>? description,

  /// Identifier for the AMI that's used to create the EC2 instance. Valid values are
  /// * `amazonlinux-2-x86_64`
  /// * `amazonlinux-2023-x86_64`
  /// * `ubuntu-18.04-x86_64`
  /// * `ubuntu-22.04-x86_64`
  /// * `resolve:ssm:/aws/service/cloud9/amis/amazonlinux-2-x86_64`
  /// * `resolve:ssm:/aws/service/cloud9/amis/amazonlinux-2023-x86_64`
  /// * `resolve:ssm:/aws/service/cloud9/amis/ubuntu-18.04-x86_64`
  /// * `resolve:ssm:/aws/service/cloud9/amis/ubuntu-22.04-x86_64`
  required final pulumi.Input<String> imageId,

  /// The type of instance to connect to the environment, e.g., `t2.micro`.
  required final pulumi.Input<String> instanceType,

  /// The name of the environment.
  final pulumi.Input<String?>? name,

  /// The ARN of the environment owner. This can be ARN of any AWS IAM principal. Defaults to the environment's creator.
  final pulumi.Input<String?>? ownerArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the subnet in Amazon VPC that AWS Cloud9 will use to communicate with the Amazon EC2 instance.
  final pulumi.Input<String?>? subnetId,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticStopTimeMinutes': ?automaticStopTimeMinutes,
      'connectionType': ?connectionType,
      'description': ?description,
      'imageId': imageId,
      'instanceType': instanceType,
      'name': ?name,
      'ownerArn': ?ownerArn,
      'region': ?region,
      'subnetId': ?subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticStopTimeMinutes: pulumi.decodeOptionalInput(
        map['automaticStopTimeMinutes'],
        pulumi.decodeInt,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerArn: pulumi.decodeOptionalInput(
        map['ownerArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
