// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_content_reference_timeouts.dart';

/// {@template pulumi_sagemaker_hub_content_reference_hub_content_reference_args_doc}
/// The set of arguments for HubContentReference.
/// {@endtemplate}
/// {@macro pulumi_sagemaker_hub_content_reference_hub_content_reference_args_doc}
class const HubContentReferenceArgs({
  /// Name of the hub content reference.
  required final pulumi.Input<String> hubContentName,

  /// Name of the private SageMaker Hub to add the content reference to.
  required final pulumi.Input<String> hubName,

  /// Minimum version of the hub content to reference. Use `"1.0.0"` to support all versions. Changing this value to an empty string forces replacement of the resource.
  final pulumi.Input<String?>? minVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the public SageMaker JumpStart hub content to reference. The ARN must not include a version suffix.
  required final pulumi.Input<String> sagemakerPublicHubContentArn,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<HubContentReferenceTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hubContentName': hubContentName,
      'hubName': hubName,
      'minVersion': ?minVersion,
      'region': ?region,
      'sagemakerPublicHubContentArn': sagemakerPublicHubContentArn,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            HubContentReferenceTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hubContentName: pulumi.decodeInput(
        map['hubContentName'],
        pulumi.decodeString,
      ),
      hubName: pulumi.decodeInput(map['hubName'], pulumi.decodeString),
      minVersion: pulumi.decodeOptionalInput(
        map['minVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sagemakerPublicHubContentArn: pulumi.decodeInput(
        map['sagemakerPublicHubContentArn'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        HubContentReferenceTimeouts.fromMap,
      ),
    );
  }
}
