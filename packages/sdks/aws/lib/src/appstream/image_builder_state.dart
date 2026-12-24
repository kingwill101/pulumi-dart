// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_builder_access_endpoint.dart';
import 'image_builder_domain_join_info.dart';
import 'image_builder_vpc_config.dart';

/// Input properties used for looking up and filtering ImageBuilder resources.
class const ImageBuilderState({
  /// Set of interface VPC endpoint (interface endpoint) objects. Maximum of 4. See below.
  final pulumi.Input<List<ImageBuilderAccessEndpoint>?>? accessEndpoints,

  /// Version of the AppStream 2.0 agent to use for this image builder.
  final pulumi.Input<String?>? appstreamAgentVersion,

  /// ARN of the AppStream image builder.
  final pulumi.Input<String?>? arn,

  /// Date and time, in UTC and extended RFC 3339 format, when the image builder was created.
  final pulumi.Input<String?>? createdTime,

  /// Description to display.
  final pulumi.Input<String?>? description,

  /// Human-readable friendly name for the AppStream image builder.
  final pulumi.Input<String?>? displayName,

  /// Configuration block for the name of the directory and organizational unit (OU) to use to join the image builder to a Microsoft Active Directory domain. See below.
  final pulumi.Input<ImageBuilderDomainJoinInfo?>? domainJoinInfo,

  /// Enables or disables default internet access for the image builder.
  final pulumi.Input<bool?>? enableDefaultInternetAccess,

  /// ARN of the IAM role to apply to the image builder.
  final pulumi.Input<String?>? iamRoleArn,

  /// ARN of the public, private, or shared image to use.
  final pulumi.Input<String?>? imageArn,

  /// Name of the image used to create the image builder.
  final pulumi.Input<String?>? imageName,

  /// Instance type to use when launching the image builder.
  final pulumi.Input<String?>? instanceType,

  /// Unique name for the image builder.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the image builder. For valid values, refer to the [AWS documentation](https://docs.aws.amazon.com/appstream2/latest/APIReference/API_ImageBuilder.html#AppStream2-Type-ImageBuilder-State).
  final pulumi.Input<String?>? state,

  /// Map of tags to assign to the instance. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block for the VPC configuration for the image builder. See below.
  final pulumi.Input<ImageBuilderVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageBuilderAccessEndpoint>,
            List<Map<String, dynamic>>
          >(
            accessEndpoints,
            (value) =>
                pulumi.Input.encodeList<
                  ImageBuilderAccessEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'appstreamAgentVersion': ?appstreamAgentVersion,
      'arn': ?arn,
      'createdTime': ?createdTime,
      'description': ?description,
      'displayName': ?displayName,
      'domainJoinInfo':
          ?pulumi.Input.mapOptionalInputValue<
            ImageBuilderDomainJoinInfo,
            Map<String, dynamic>
          >(domainJoinInfo, (value) => value.toMap()),
      'enableDefaultInternetAccess': ?enableDefaultInternetAccess,
      'iamRoleArn': ?iamRoleArn,
      'imageArn': ?imageArn,
      'imageName': ?imageName,
      'instanceType': ?instanceType,
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ImageBuilderVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessEndpoints: pulumi.decodeOptionalInput(
        map['accessEndpoints'],
        (value) =>
            pulumi.decodeObjectList(value, ImageBuilderAccessEndpoint.fromMap),
      ),
      appstreamAgentVersion: pulumi.decodeOptionalInput(
        map['appstreamAgentVersion'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      domainJoinInfo: pulumi.decodeOptionalObjectInput(
        map['domainJoinInfo'],
        ImageBuilderDomainJoinInfo.fromMap,
      ),
      enableDefaultInternetAccess: pulumi.decodeOptionalInput(
        map['enableDefaultInternetAccess'],
        pulumi.decodeBool,
      ),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
      imageArn: pulumi.decodeOptionalInput(
        map['imageArn'],
        pulumi.decodeString,
      ),
      imageName: pulumi.decodeOptionalInput(
        map['imageName'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptionalInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        ImageBuilderVpcConfig.fromMap,
      ),
    );
  }
}
