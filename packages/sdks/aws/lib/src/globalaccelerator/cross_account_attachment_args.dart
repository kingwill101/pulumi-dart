// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cross_account_attachment_resource.dart';

/// {@template pulumi_globalaccelerator_cross_account_attachment_cross_account_attachment_args_doc}
/// The set of arguments for CrossAccountAttachment.
/// {@endtemplate}
/// {@macro pulumi_globalaccelerator_cross_account_attachment_cross_account_attachment_args_doc}
class const CrossAccountAttachmentArgs({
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
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
    );
  }
}
