// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_stack_tags_args_doc}
/// The set of arguments for StackTags.
/// {@endtemplate}
/// {@macro pulumi_index_stack_tags_args_doc}
class const StackTagsArgs({
  /// Organization name.
  required final pulumi.Input<String> organization,

  /// Project name.
  required final pulumi.Input<String> project,

  /// Stack name.
  required final pulumi.Input<String> stack,

  /// Map of tag names to values. Each entry represents a stack tag.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organization': organization,
      'project': project,
      'stack': stack,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      stack: pulumi.decodeInput(map['stack'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
