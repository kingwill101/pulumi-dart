// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering InstanceProfile resources.
class const InstanceProfileState({
  /// ARN of the instance profile.
  final pulumi.Input<String?>? arn,

  /// Availability Zone where the instance profile runs. Default is a random, system-chosen Availability Zone.
  final pulumi.Input<String?>? availabilityZone,

  /// Description for the instance profile.
  final pulumi.Input<String?>? description,

  /// ARN of the KMS key used to encrypt the connection parameters for the instance profile. If you don't specify a value, DMS uses your default encryption key.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name for the instance profile. If omitted, DMS assigns a generated name.
  final pulumi.Input<String?>? name,

  /// Network type for the instance profile. Valid values are `IPV4`, `IPV6`, and `DUAL`.
  final pulumi.Input<String?>? networkType,

  /// Whether the instance profile is publicly accessible. Default is `true`.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Subnet group to associate with the instance profile.
  final pulumi.Input<String?>? subnetGroupIdentifier,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// VPC security group IDs to be used with the instance profile. The VPC security groups must work with the VPC containing the instance profile.
  final pulumi.Input<List<String>?>? vpcSecurityGroupIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZone': ?availabilityZone,
      'description': ?description,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'networkType': ?networkType,
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'subnetGroupIdentifier': ?subnetGroupIdentifier,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcSecurityGroupIds': ?vpcSecurityGroupIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZone: pulumi.decodeOptionalInput(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkType: pulumi.decodeOptionalInput(
        map['networkType'],
        pulumi.decodeString,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetGroupIdentifier: pulumi.decodeOptionalInput(
        map['subnetGroupIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcSecurityGroupIds: pulumi.decodeOptionalInput(
        map['vpcSecurityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
