// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Tag resources.
class const TagState({
  /// Name of the source image.
  final pulumi.Input<String?>? sourceImage,

  /// ImageID of the source image in the format of `sha256:&lt;&lt;ID&gt;&gt;`
  final pulumi.Input<String?>? sourceImageId,

  /// List of values which cause the tag to be (re)created. This is useful for triggering a new tag when the source image changes.
  final pulumi.Input<List<String>?>? tagTriggers,

  /// Name of the target image.
  final pulumi.Input<String?>? targetImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sourceImage': ?sourceImage,
      'sourceImageId': ?sourceImageId,
      'tagTriggers': ?tagTriggers,
      'targetImage': ?targetImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sourceImage: pulumi.decodeOptionalInput(
        map['sourceImage'],
        pulumi.decodeString,
      ),
      sourceImageId: pulumi.decodeOptionalInput(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      tagTriggers: pulumi.decodeOptionalInput(
        map['tagTriggers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetImage: pulumi.decodeOptionalInput(
        map['targetImage'],
        pulumi.decodeString,
      ),
    );
  }
}
