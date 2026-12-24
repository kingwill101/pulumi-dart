// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_account_attachment_resource.dart';

/// Input properties used for looking up and filtering CrossAccountAttachment resources.
class const CrossAccountAttachmentState({
  /// ARN of the Cross Account Attachment.
  final pulumi.Input<String?>? arn,

  /// Creation Time when the Cross Account Attachment.
  final pulumi.Input<String?>? createdTime,

  /// Last modified time of the Cross Account Attachment.
  final pulumi.Input<String?>? lastModifiedTime,

  /// Name of the Cross Account Attachment.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// List of AWS account IDs that are allowed to associate resources with the accelerator.
  final pulumi.Input<List<String>?>? principals,

  /// List of resources to be associated with the accelerator. See `resource` below.
  final pulumi.Input<List<CrossAccountAttachmentResource>?>? resources,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdTime': ?createdTime,
      'lastModifiedTime': ?lastModifiedTime,
      'name': ?name,
      'principals': ?principals,
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            List<CrossAccountAttachmentResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  CrossAccountAttachmentResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      principals: pulumi.decodeOptionalInput(
        map['principals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          CrossAccountAttachmentResource.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
