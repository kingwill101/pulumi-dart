// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_waf_regex_pattern_set_regex_pattern_set_args_doc}
/// The set of arguments for RegexPatternSet.
/// {@endtemplate}
/// {@macro pulumi_waf_regex_pattern_set_regex_pattern_set_args_doc}
class const RegexPatternSetArgs({
  /// Name or description of the Regex Pattern Set.
  final pulumi.Input<String?>? name,

  /// List of regular expression (regex) patterns for AWS WAF to search for, such as `B[a@]dB[o0]t`.
  final pulumi.Input<List<String>?>? regexPatternStrings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'regexPatternStrings': ?regexPatternStrings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regexPatternStrings: pulumi.decodeOptionalInput(
        map['regexPatternStrings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
