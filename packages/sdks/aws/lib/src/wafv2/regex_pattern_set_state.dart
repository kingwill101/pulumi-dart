// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_pattern_set_regular_expression.dart';

/// Input properties used for looking up and filtering RegexPatternSet resources.
class const RegexPatternSetState({
  /// ARN that identifies the set.
  final pulumi.Input<String?>? arn,

  /// Friendly description of the regular expression pattern set.
  final pulumi.Input<String?>? description,

  /// Token used for optimistic locking of the regex pattern set.
  final pulumi.Input<String?>? lockToken,

  /// Friendly name of the regular expression pattern set. If omitted, the provider will assign a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// One or more blocks of regular expression patterns that you want AWS WAF to search for, such as `B[a@]dB[o0]t`. See `regularExpression` Block below for details.
  final pulumi.Input<List<RegexPatternSetRegularExpression>?>?
  regularExpressions,

  /// Whether this is for an AWS CloudFront distribution or for a regional application. Valid values are `CLOUDFRONT` or `REGIONAL`. To work with CloudFront, you must also specify the region `us-east-1` (N. Virginia) on the AWS provider.
  final pulumi.Input<String?>? scope,

  /// Map of key:value pairs to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'lockToken': ?lockToken,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      'regularExpressions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegexPatternSetRegularExpression>,
            List<Map<String, dynamic>>
          >(
            regularExpressions,
            (value) =>
                pulumi.Input.encodeList<
                  RegexPatternSetRegularExpression,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scope': ?scope,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lockToken: pulumi.decodeOptionalInput(
        map['lockToken'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regularExpressions: pulumi.decodeOptionalInput(
        map['regularExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          RegexPatternSetRegularExpression.fromMap,
        ),
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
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
