// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLifecyclePolicyDocumentRuleSelection({
  /// Specify a count number. If the `countType` used is `imageCountMoreThan`, then the value is the maximum number of images that you want to retain in your repository. If the `countType` used is `sinceImagePushed`, then the value is the maximum age limit for your images. If the `countType` used is `sinceImagePulled`, then the value is the maximum number of days since the image was last pulled. If the `countType` used is `sinceImageTransitioned`, then the value is the maximum number of days since the image was archived.
  required final pulumi.Input<int> countNumber,

  /// Specify a count type to apply to the images. If `countType` is set to `imageCountMoreThan`, you also specify `countNumber` to create a rule that sets a limit on the number of images that exist in your repository. If `countType` is set to `sinceImagePushed`, `sinceImagePulled`, or `sinceImageTransitioned`, you also specify `countUnit` and `countNumber` to specify a time limit on the images that exist in your repository.
  required final pulumi.Input<String> countType,

  /// Specify a count unit of `days` to indicate that as the unit of time, in addition to `countNumber`, which is the number of days.
  final pulumi.Input<String?>? countUnit,

  /// The rule will only select images of this storage class. When using a `countType` of `imageCountMoreThan`, `sinceImagePushed`, or `sinceImagePulled`, the only supported value is `standard`. When using a `countType` of `sinceImageTransitioned`, this is required, and the only supported value is `archive`. If you omit this, the value of `standard` will be used.
  final pulumi.Input<String?>? storageClass,

  /// You must specify a comma-separated list of image tag patterns that may contain wildcards (\*) on which to take action with your lifecycle policy. For example, if your images are tagged as `prod`, `prod1`, `prod2`, and so on, you would use the tag pattern list `["prod\*"]` to specify all of them. If you specify multiple tags, only the images with all specified tags are selected. There is a maximum limit of four wildcards (\*) per string. For example, `["*test*1*2*3", "test*1*2*3*"]` is valid but `["test*1*2*3*4*5*6"]` is invalid.
  final pulumi.Input<List<String>?>? tagPatternLists,

  /// You must specify a comma-separated list of image tag prefixes on which to take action with your lifecycle policy. For example, if your images are tagged as `prod`, `prod1`, `prod2`, and so on, you would use the tag prefix "prod" to specify all of them. If you specify multiple tags, only images with all specified tags are selected.
  final pulumi.Input<List<String>?>? tagPrefixLists,

  /// Determines whether the lifecycle policy rule that you are adding specifies a tag for an image. Acceptable options are `tagged`, `untagged`, or `any`. If you specify `any`, then all images have the rule evaluated against them. If you specify `tagged`, then you must also specify a `tagPrefixList` value or a `tagPatternList` value. If you specify `untagged`, then you must omit both `tagPrefixList` and `tagPatternList`.
  required final pulumi.Input<String> tagStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countNumber': countNumber,
      'countType': countType,
      'countUnit': ?countUnit,
      'storageClass': ?storageClass,
      'tagPatternLists': ?tagPatternLists,
      'tagPrefixLists': ?tagPrefixLists,
      'tagStatus': tagStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countNumber: pulumi.decodeInput(map['countNumber'], pulumi.decodeInt),
      countType: pulumi.decodeInput(map['countType'], pulumi.decodeString),
      countUnit: pulumi.decodeOptionalInput(
        map['countUnit'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      tagPatternLists: pulumi.decodeOptionalInput(
        map['tagPatternLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagPrefixLists: pulumi.decodeOptionalInput(
        map['tagPrefixLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagStatus: pulumi.decodeInput(map['tagStatus'], pulumi.decodeString),
    );
  }
}
