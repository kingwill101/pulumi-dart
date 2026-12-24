// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Function resources.
class const FunctionState({
  /// ARN identifying your CloudFront Function.
  final pulumi.Input<String?>? arn,

  /// Source code of the function. Must be between 1 and 40960 bytes.
  final pulumi.Input<String?>? code,

  /// Comment. Must not exceed 128 characters.
  final pulumi.Input<String?>? comment,

  /// ETag hash of the function. This is the value for the `DEVELOPMENT` stage of the function.
  final pulumi.Input<String?>? etag,

  /// List of `aws.cloudfront.KeyValueStore` ARNs to be associated to the function. AWS limits associations to one key value store per function.
  final pulumi.Input<List<String>?>? keyValueStoreAssociations,

  /// ETag hash of any `LIVE` stage of the function.
  final pulumi.Input<String?>? liveStageEtag,

  /// Unique name for your CloudFront Function. Valid names contain only alphanumeric characters, hyphens, and underscores, and must be between 1 and 64 characters.
  final pulumi.Input<String?>? name,

  /// Whether to publish creation/change as Live CloudFront Function Version. Defaults to `true`.
  final pulumi.Input<bool?>? publish,

  /// Identifier of the function's runtime. Valid values are `cloudfront-js-1.0` and `cloudfront-js-2.0`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? runtime,

  /// Status of the function. Can be `UNPUBLISHED`, `UNASSOCIATED` or `ASSOCIATED`.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'code': ?code,
      'comment': ?comment,
      'etag': ?etag,
      'keyValueStoreAssociations': ?keyValueStoreAssociations,
      'liveStageEtag': ?liveStageEtag,
      'name': ?name,
      'publish': ?publish,
      'runtime': ?runtime,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      keyValueStoreAssociations: pulumi.decodeOptionalInput(
        map['keyValueStoreAssociations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      liveStageEtag: pulumi.decodeOptionalInput(
        map['liveStageEtag'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publish: pulumi.decodeOptionalInput(map['publish'], pulumi.decodeBool),
      runtime: pulumi.decodeOptionalInput(map['runtime'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
