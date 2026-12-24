// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'space_ownership_settings.dart';
import 'space_space_settings.dart';
import 'space_space_sharing_settings.dart';

/// Input properties used for looking up and filtering Space resources.
class const SpaceState({
  /// Space's ARN.
  final pulumi.Input<String?>? arn,

  /// The ID of the associated Domain.
  final pulumi.Input<String?>? domainId,

  /// The ID of the space's profile in the Amazon Elastic File System volume.
  final pulumi.Input<String?>? homeEfsFileSystemUid,

  /// A collection of ownership settings. Required if `spaceSharingSettings` is set. See `ownershipSettings` Block below.
  final pulumi.Input<SpaceOwnershipSettings?>? ownershipSettings,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The name of the space that appears in the SageMaker AI Studio UI.
  final pulumi.Input<String?>? spaceDisplayName,

  /// The name of the space.
  final pulumi.Input<String?>? spaceName,

  /// A collection of space settings. See `spaceSettings` Block below.
  final pulumi.Input<SpaceSpaceSettings?>? spaceSettings,

  /// A collection of space sharing settings. Required if `ownershipSettings` is set. See `spaceSharingSettings` Block below.
  final pulumi.Input<SpaceSpaceSharingSettings?>? spaceSharingSettings,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Returns the URL of the space. If the space is created with Amazon Web Services IAM Identity Center (Successor to Amazon Web Services Single Sign-On) authentication, users can navigate to the URL after appending the respective redirect parameter for the application type to be federated through Amazon Web Services IAM Identity Center.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'domainId': ?domainId,
      'homeEfsFileSystemUid': ?homeEfsFileSystemUid,
      'ownershipSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceOwnershipSettings,
            Map<String, dynamic>
          >(ownershipSettings, (value) => value.toMap()),
      'region': ?region,
      'spaceDisplayName': ?spaceDisplayName,
      'spaceName': ?spaceName,
      'spaceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceSpaceSettings,
            Map<String, dynamic>
          >(spaceSettings, (value) => value.toMap()),
      'spaceSharingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SpaceSpaceSharingSettings,
            Map<String, dynamic>
          >(spaceSharingSettings, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      domainId: pulumi.decodeOptionalInput(
        map['domainId'],
        pulumi.decodeString,
      ),
      homeEfsFileSystemUid: pulumi.decodeOptionalInput(
        map['homeEfsFileSystemUid'],
        pulumi.decodeString,
      ),
      ownershipSettings: pulumi.decodeOptionalObjectInput(
        map['ownershipSettings'],
        SpaceOwnershipSettings.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spaceDisplayName: pulumi.decodeOptionalInput(
        map['spaceDisplayName'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeOptionalInput(
        map['spaceName'],
        pulumi.decodeString,
      ),
      spaceSettings: pulumi.decodeOptionalObjectInput(
        map['spaceSettings'],
        SpaceSpaceSettings.fromMap,
      ),
      spaceSharingSettings: pulumi.decodeOptionalObjectInput(
        map['spaceSharingSettings'],
        SpaceSpaceSharingSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
