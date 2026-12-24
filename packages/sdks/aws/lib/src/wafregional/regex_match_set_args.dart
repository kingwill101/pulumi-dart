// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'regex_match_set_regex_match_tuple.dart';

/// {@template pulumi_wafregional_regex_match_set_regex_match_set_args_doc}
/// The set of arguments for RegexMatchSet.
/// {@endtemplate}
/// {@macro pulumi_wafregional_regex_match_set_regex_match_set_args_doc}
class const RegexMatchSetArgs({
  /// Name or description of the Regex Match Set.
  final pulumi.Input<String?>? name,

  /// Regular expression pattern that you want AWS WAF to search for in web requests, the location in requests that you want AWS WAF to search, and other settings. See `regexMatchTuple` Block below for details.
  final pulumi.Input<List<RegexMatchSetRegexMatchTuple>?>? regexMatchTuples,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'regexMatchTuples':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegexMatchSetRegexMatchTuple>,
            List<Map<String, dynamic>>
          >(
            regexMatchTuples,
            (value) =>
                pulumi.Input.encodeList<
                  RegexMatchSetRegexMatchTuple,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regexMatchTuples: pulumi.decodeOptionalInput(
        map['regexMatchTuples'],
        (value) => pulumi.decodeObjectList(
          value,
          RegexMatchSetRegexMatchTuple.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
