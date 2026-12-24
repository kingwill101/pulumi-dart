// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'efs_location_ec2_config.dart';

/// Input properties used for looking up and filtering EfsLocation resources.
class const EfsLocationState({
  /// ARN of the access point that DataSync uses to access the Amazon EFS file system.
  final pulumi.Input<String?>? accessPointArn,

  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// Configuration block containing EC2 configurations for connecting to the EFS File System.
  final pulumi.Input<EfsLocationEc2Config?>? ec2Config,

  /// ARN of EFS File System.
  final pulumi.Input<String?>? efsFileSystemArn,

  /// Specifies an Identity and Access Management (IAM) role that DataSync assumes when mounting the Amazon EFS file system.
  final pulumi.Input<String?>? fileSystemAccessRoleArn,

  /// Specifies whether you want DataSync to use TLS encryption when transferring data to or from your Amazon EFS file system. Valid values are `NONE` and `TLS1_2`.
  final pulumi.Input<String?>? inTransitEncryption,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Subdirectory to perform actions as source or destination. Default `/`.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPointArn': ?accessPointArn,
      'arn': ?arn,
      'ec2Config':
          ?pulumi.Input.mapOptionalInputValue<
            EfsLocationEc2Config,
            Map<String, dynamic>
          >(ec2Config, (value) => value.toMap()),
      'efsFileSystemArn': ?efsFileSystemArn,
      'fileSystemAccessRoleArn': ?fileSystemAccessRoleArn,
      'inTransitEncryption': ?inTransitEncryption,
      'region': ?region,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPointArn: pulumi.decodeOptionalInput(
        map['accessPointArn'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      ec2Config: pulumi.decodeOptionalObjectInput(
        map['ec2Config'],
        EfsLocationEc2Config.fromMap,
      ),
      efsFileSystemArn: pulumi.decodeOptionalInput(
        map['efsFileSystemArn'],
        pulumi.decodeString,
      ),
      fileSystemAccessRoleArn: pulumi.decodeOptionalInput(
        map['fileSystemAccessRoleArn'],
        pulumi.decodeString,
      ),
      inTransitEncryption: pulumi.decodeOptionalInput(
        map['inTransitEncryption'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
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
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
