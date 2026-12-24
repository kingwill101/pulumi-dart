// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RegexPatternSet resources.
class const RegexPatternSetState({
  /// ARN.
  final pulumi.Input<String?>? arn,

  /// Name or description of the Regex Pattern Set.
  final pulumi.Input<String?>? name,

  /// List of regular expression (regex) patterns for AWS WAF to search for, such as `B[a@]dB[o0]t`.
  final pulumi.Input<List<String>?>? regexPatternStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'regexPatternStrings': ?regexPatternStrings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regexPatternStrings: pulumi.decodeOptionalInput(
        map['regexPatternStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
