// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'regex_match_set_regex_match_tuple.dart';

/// {@template pulumi_waf_regex_match_set_regex_match_set_args_doc}
/// The set of arguments for RegexMatchSet.
/// {@endtemplate}
/// {@macro pulumi_waf_regex_match_set_regex_match_set_args_doc}
class RegexMatchSetArgs {
  /// Name or description of the Regex Match Set.
  final pulumi.Input<String?>? name;
  /// Regular expression pattern to search for in web requests, the location in requests to search, and other settings. See `regexMatchTuple` Block below for details.
  final pulumi.Input<List<RegexMatchSetRegexMatchTuple>?>? regexMatchTuples;

  /// Creates a new [RegexMatchSetArgs].
  /// [name] Name or description of the Regex Match Set.
  /// [regexMatchTuples] Regular expression pattern to search for in web requests, the location in requests to search, and other settings. See `regexMatchTuple` Block below for details.
  const RegexMatchSetArgs({
    this.name,
    this.regexMatchTuples,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'regexMatchTuples': ?pulumi.Input.mapOptionalInputValue<List<RegexMatchSetRegexMatchTuple>, List<Map<String, dynamic>>>(regexMatchTuples, (value) => pulumi.Input.encodeList<RegexMatchSetRegexMatchTuple, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory RegexMatchSetArgs.fromMap(Map<String, dynamic> map) {
    return RegexMatchSetArgs(
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      regexMatchTuples: (() { final guardedValue = map['regexMatchTuples']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<RegexMatchSetRegexMatchTuple>(guardedValue, (value) => RegexMatchSetRegexMatchTuple.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
