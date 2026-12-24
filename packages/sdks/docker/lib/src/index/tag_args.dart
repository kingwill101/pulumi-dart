// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_tag_tag_args_doc}
/// The set of arguments for Tag.
/// {@endtemplate}
/// {@macro pulumi_index_tag_tag_args_doc}
class const TagArgs({
  /// Name of the source image.
  required final pulumi.Input<String> sourceImage,

  /// List of values which cause the tag to be (re)created. This is useful for triggering a new tag when the source image changes.
  final pulumi.Input<List<String>?>? tagTriggers,

  /// Name of the target image.
  required final pulumi.Input<String> targetImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceImage': sourceImage,
      'tagTriggers': ?tagTriggers,
      'targetImage': targetImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceImage: pulumi.decodeInput(map['sourceImage'], pulumi.decodeString),
      tagTriggers: pulumi.decodeOptionalInput(
        map['tagTriggers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetImage: pulumi.decodeInput(map['targetImage'], pulumi.decodeString),
    );
  }
}
