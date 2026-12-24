// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_content_reference_timeouts.dart';

/// Input properties used for looking up and filtering HubContentReference resources.
class const HubContentReferenceState({
  /// ARN of the private SageMaker Hub that contains the content reference.
  final pulumi.Input<String?>? hubArn,

  /// ARN of the hub content reference (without version suffix). The minVersion is stripped off from the end of this ARN to make it usable to list tags.
  final pulumi.Input<String?>? hubContentArn,

  /// Name of the hub content reference.
  final pulumi.Input<String?>? hubContentName,

  /// Status of the hub content reference. Valid values include `Available`, `Importing`, `Deleting`, `ImportFailed`, `DeleteFailed`.
  final pulumi.Input<String?>? hubContentStatus,

  /// Version of the hub content reference.
  final pulumi.Input<String?>? hubContentVersion,

  /// Name of the private SageMaker Hub to add the content reference to.
  final pulumi.Input<String?>? hubName,

  /// Minimum version of the hub content to reference. Use `"1.0.0"` to support all versions. Changing this value to an empty string forces replacement of the resource.
  final pulumi.Input<String?>? minVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the public SageMaker JumpStart hub content to reference. The ARN must not include a version suffix.
  final pulumi.Input<String?>? sagemakerPublicHubContentArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<HubContentReferenceTimeouts?>? timeouts,

  /// ARN of the hub content reference, including the version suffix. Use this for `hub_access_config.hub_content_arn` in `aws.sagemaker.Model`.
  final pulumi.Input<String?>? versionedHubContentArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubArn': ?hubArn,
      'hubContentArn': ?hubContentArn,
      'hubContentName': ?hubContentName,
      'hubContentStatus': ?hubContentStatus,
      'hubContentVersion': ?hubContentVersion,
      'hubName': ?hubName,
      'minVersion': ?minVersion,
      'region': ?region,
      'sagemakerPublicHubContentArn': ?sagemakerPublicHubContentArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            HubContentReferenceTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'versionedHubContentArn': ?versionedHubContentArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubArn: pulumi.decodeOptionalInput(map['hubArn'], pulumi.decodeString),
      hubContentArn: pulumi.decodeOptionalInput(
        map['hubContentArn'],
        pulumi.decodeString,
      ),
      hubContentName: pulumi.decodeOptionalInput(
        map['hubContentName'],
        pulumi.decodeString,
      ),
      hubContentStatus: pulumi.decodeOptionalInput(
        map['hubContentStatus'],
        pulumi.decodeString,
      ),
      hubContentVersion: pulumi.decodeOptionalInput(
        map['hubContentVersion'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeOptionalInput(map['hubName'], pulumi.decodeString),
      minVersion: pulumi.decodeOptionalInput(
        map['minVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sagemakerPublicHubContentArn: pulumi.decodeOptionalInput(
        map['sagemakerPublicHubContentArn'],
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
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        HubContentReferenceTimeouts.fromMap,
      ),
      versionedHubContentArn: pulumi.decodeOptionalInput(
        map['versionedHubContentArn'],
        pulumi.decodeString,
      ),
    );
  }
}
