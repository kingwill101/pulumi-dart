// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'infrastructure_configuration_instance_metadata_options.dart';
import 'infrastructure_configuration_logging.dart';
import 'infrastructure_configuration_placement.dart';

/// Input properties used for looking up and filtering InfrastructureConfiguration resources.
class const InfrastructureConfigurationState({
  /// ARN of the configuration.
  final pulumi.Input<String?>? arn,

  /// Date when the configuration was created.
  final pulumi.Input<String?>? dateCreated,

  /// Date when the configuration was updated.
  final pulumi.Input<String?>? dateUpdated,

  /// Description for the configuration.
  final pulumi.Input<String?>? description,

  /// Configuration block with instance metadata options for the HTTP requests that pipeline builds use to launch EC2 build and test instances. Detailed below.
  final pulumi.Input<InfrastructureConfigurationInstanceMetadataOptions?>?
  instanceMetadataOptions,

  /// Name of IAM Instance Profile.
  final pulumi.Input<String?>? instanceProfileName,

  /// Set of EC2 Instance Types.
  final pulumi.Input<List<String>?>? instanceTypes,

  /// Name of EC2 Key Pair.
  final pulumi.Input<String?>? keyPair,

  /// Configuration block with logging settings. Detailed below.
  final pulumi.Input<InfrastructureConfigurationLogging?>? logging,

  /// Name for the configuration.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Configuration block with placement settings that define where the instances that are launched from your image will run. Detailed below.
  final pulumi.Input<InfrastructureConfigurationPlacement?>? placement,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags to assign to infrastructure created by the configuration.
  final pulumi.Input<Map<String, String>?>? resourceTags,

  /// Set of EC2 Security Group identifiers.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// ARN of SNS Topic.
  final pulumi.Input<String?>? snsTopicArn,

  /// EC2 Subnet identifier. Also requires `securityGroupIds` argument.
  final pulumi.Input<String?>? subnetId,

  /// Key-value map of resource tags to assign to the configuration. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Enable if the instance should be terminated when the pipeline fails. Defaults to `false`.
  final pulumi.Input<bool?>? terminateInstanceOnFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'dateCreated': ?dateCreated,
      'dateUpdated': ?dateUpdated,
      'description': ?description,
      'instanceMetadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InfrastructureConfigurationInstanceMetadataOptions,
            Map<String, dynamic>
          >(instanceMetadataOptions, (value) => value.toMap()),
      'instanceProfileName': ?instanceProfileName,
      'instanceTypes': ?instanceTypes,
      'keyPair': ?keyPair,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            InfrastructureConfigurationLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'name': ?name,
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            InfrastructureConfigurationPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'region': ?region,
      'resourceTags': ?resourceTags,
      'securityGroupIds': ?securityGroupIds,
      'snsTopicArn': ?snsTopicArn,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'terminateInstanceOnFailure': ?terminateInstanceOnFailure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dateCreated: pulumi.decodeOptionalInput(
        map['dateCreated'],
        pulumi.decodeString,
      ),
      dateUpdated: pulumi.decodeOptionalInput(
        map['dateUpdated'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceMetadataOptions: pulumi.decodeOptionalObjectInput(
        map['instanceMetadataOptions'],
        InfrastructureConfigurationInstanceMetadataOptions.fromMap,
      ),
      instanceProfileName: pulumi.decodeOptionalInput(
        map['instanceProfileName'],
        pulumi.decodeString,
      ),
      instanceTypes: pulumi.decodeOptionalInput(
        map['instanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyPair: pulumi.decodeOptionalInput(map['keyPair'], pulumi.decodeString),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        InfrastructureConfigurationLogging.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        InfrastructureConfigurationPlacement.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceTags: pulumi.decodeOptionalInput(
        map['resourceTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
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
      terminateInstanceOnFailure: pulumi.decodeOptionalInput(
        map['terminateInstanceOnFailure'],
        pulumi.decodeBool,
      ),
    );
  }
}
