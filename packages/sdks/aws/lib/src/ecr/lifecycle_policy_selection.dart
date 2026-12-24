// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents selection criteria for an ECR lifecycle policy rule.
class const LifecyclePolicySelection({
  /// The count number to use with the count type.
  required final pulumi.Input<int> countNumber,

  /// The type of count to perform. Either 'imageCountMoreThan', 'sinceImagePushed', 'sinceImagePulled', or 'sinceImageTransitioned'.
  required final pulumi.Input<dynamic> countType,

  /// The unit of time for count types based on image age. Required when 'countType' is 'sinceImagePushed', 'sinceImagePulled', or 'sinceImageTransitioned'. The only supported value is 'days'.
  final pulumi.Input<String?>? countUnit,

  /// The image storage class to select. Required when 'countType' is 'sinceImageTransitioned' (must be 'archive'). For 'imageCountMoreThan', 'sinceImagePushed', and 'sinceImagePulled', the only supported value is 'standard'. If omitted, ECR uses 'standard'.
  final pulumi.Input<String?>? storageClass,

  /// A list of image tag patterns on which to take action.
  final pulumi.Input<List<String>?>? tagPatternList,

  /// A list of image tag prefixes on which to take action.
  final pulumi.Input<List<String>?>? tagPrefixList,

  /// The tag status of the image. Either 'tagged', 'untagged', or 'any'.
  required final pulumi.Input<dynamic> tagStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'countNumber': countNumber,
      'countType': countType,
      'countUnit': ?countUnit,
      'storageClass': ?storageClass,
      'tagPatternList': ?tagPatternList,
      'tagPrefixList': ?tagPrefixList,
      'tagStatus': tagStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      countNumber: pulumi.decodeInput(map['countNumber'], pulumi.decodeInt),
      countType: pulumi.decodeInput(map['countType'], (value) => value),
      countUnit: pulumi.decodeOptionalInput(
        map['countUnit'],
        pulumi.decodeString,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      tagPatternList: pulumi.decodeOptionalInput(
        map['tagPatternList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagPrefixList: pulumi.decodeOptionalInput(
        map['tagPrefixList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tagStatus: pulumi.decodeInput(map['tagStatus'], (value) => value),
    );
  }
}
