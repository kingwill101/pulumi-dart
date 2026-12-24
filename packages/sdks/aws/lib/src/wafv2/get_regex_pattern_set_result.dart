// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regex_pattern_set_regular_expression.dart';

/// Result data returned by getRegexPatternSet.
class const GetRegexPatternSetResult({
  /// ARN of the entity.
  final String? arn,

  /// Description of the set that helps with identification.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// One or more blocks of regular expression patterns that AWS WAF is searching for. See `regularExpression` Block below for details.
  final List<GetRegexPatternSetRegularExpression>? regularExpressions,
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'regularExpressions': ?switch (regularExpressions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegexPatternSetRegularExpression,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      regularExpressions: pulumi.decodeOptional(
        map['regularExpressions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegexPatternSetRegularExpression.fromMap,
        ),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
