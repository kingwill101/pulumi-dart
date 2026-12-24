// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'infrastructure_configuration_instance_metadata_options.dart';
import 'infrastructure_configuration_logging.dart';
import 'infrastructure_configuration_placement.dart';

/// {@template pulumi_imagebuilder_infrastructure_configuration_infrastructure_configuration_args_doc}
/// The set of arguments for InfrastructureConfiguration.
/// {@endtemplate}
/// {@macro pulumi_imagebuilder_infrastructure_configuration_infrastructure_configuration_args_doc}
class const InfrastructureConfigurationArgs({
  /// Description for the configuration.
  final pulumi.Input<String?>? description,

  /// Configuration block with instance metadata options for the HTTP requests that pipeline builds use to launch EC2 build and test instances. Detailed below.
  final pulumi.Input<InfrastructureConfigurationInstanceMetadataOptions?>?
  instanceMetadataOptions,

  /// Name of IAM Instance Profile.
  required final pulumi.Input<String> instanceProfileName,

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

  /// Enable if the instance should be terminated when the pipeline fails. Defaults to `false`.
  final pulumi.Input<bool?>? terminateInstanceOnFailure,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'instanceMetadataOptions':
          ?pulumi.Input.mapOptionalInputValue<
            InfrastructureConfigurationInstanceMetadataOptions,
            Map<String, dynamic>
          >(instanceMetadataOptions, (value) => value.toMap()),
      'instanceProfileName': instanceProfileName,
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
      'terminateInstanceOnFailure': ?terminateInstanceOnFailure,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      instanceMetadataOptions: pulumi.decodeOptionalObjectInput(
        map['instanceMetadataOptions'],
        InfrastructureConfigurationInstanceMetadataOptions.fromMap,
      ),
      instanceProfileName: pulumi.decodeInput(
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
      terminateInstanceOnFailure: pulumi.decodeOptionalInput(
        map['terminateInstanceOnFailure'],
        pulumi.decodeBool,
      ),
    );
  }
}
