// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_function_function_args_doc}
/// The set of arguments for Function.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_function_function_args_doc}
class const FunctionArgs({
  /// Source code of the function. Must be between 1 and 40960 bytes.
  required final pulumi.Input<String> code,

  /// Comment. Must not exceed 128 characters.
  final pulumi.Input<String?>? comment,

  /// List of `aws.cloudfront.KeyValueStore` ARNs to be associated to the function. AWS limits associations to one key value store per function.
  final pulumi.Input<List<String>?>? keyValueStoreAssociations,

  /// Unique name for your CloudFront Function. Valid names contain only alphanumeric characters, hyphens, and underscores, and must be between 1 and 64 characters.
  final pulumi.Input<String?>? name,

  /// Whether to publish creation/change as Live CloudFront Function Version. Defaults to `true`.
  final pulumi.Input<bool?>? publish,

  /// Identifier of the function's runtime. Valid values are `cloudfront-js-1.0` and `cloudfront-js-2.0`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> runtime,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'comment': ?comment,
      'keyValueStoreAssociations': ?keyValueStoreAssociations,
      'name': ?name,
      'publish': ?publish,
      'runtime': runtime,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      keyValueStoreAssociations: pulumi.decodeOptionalInput(
        map['keyValueStoreAssociations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publish: pulumi.decodeOptionalInput(map['publish'], pulumi.decodeBool),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
