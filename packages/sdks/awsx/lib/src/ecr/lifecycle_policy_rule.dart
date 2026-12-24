// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_tag_status.dart';

/// A lifecycle policy rule that determine which images in a repository should be expired.
class const LifecyclePolicyRule({
  /// Describes the purpose of a rule within a lifecycle policy.
  final pulumi.Input<String?>? description,

  /// The maximum age limit (in days) for your images. Either [maximumNumberOfImages] or [maximumAgeLimit] must be provided.
  final pulumi.Input<double?>? maximumAgeLimit,

  /// The maximum number of images that you want to retain in your repository. Either [maximumNumberOfImages] or [maximumAgeLimit] must be provided.
  final pulumi.Input<double?>? maximumNumberOfImages,

  /// A list of image tag prefixes on which to take action with your lifecycle policy. Only used if you specified "tagStatus": "tagged". For example, if your images are tagged as prod, prod1, prod2, and so on, you would use the tag prefix prod to specify all of them. If you specify multiple tags, only the images with all specified tags are selected.
  final pulumi.Input<List<String>?>? tagPrefixList,

  /// Determines whether the lifecycle policy rule that you are adding specifies a tag for an image. Acceptable options are tagged, untagged, or any. If you specify any, then all images have the rule evaluated against them. If you specify tagged, then you must also specify a tagPrefixList value. If you specify untagged, then you must omit tagPrefixList.
  required final pulumi.Input<LifecycleTagStatus> tagStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'maximumAgeLimit': ?maximumAgeLimit,
      'maximumNumberOfImages': ?maximumNumberOfImages,
      'tagPrefixList': ?tagPrefixList,
      'tagStatus': pulumi.Input.mapInputValue<LifecycleTagStatus, String>(
        tagStatus,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      maximumAgeLimit: pulumi.decodeOptionalInput(
        map['maximumAgeLimit'],
        pulumi.decodeNumber,
      ),
      maximumNumberOfImages: pulumi.decodeOptionalInput(
        map['maximumNumberOfImages'],
        pulumi.decodeNumber,
      ),
      tagPrefixList: pulumi.decodeOptionalInput(
        map['tagPrefixList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagStatus: pulumi.decodeEnumInput(
        map['tagStatus'],
        LifecycleTagStatus.fromValue,
      ),
    );
  }
}
