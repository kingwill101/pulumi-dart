// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'regex_match_set_regex_match_tuple.dart';

/// Input properties used for looking up and filtering RegexMatchSet resources.
class RegexMatchSetState {
  /// ARN.
  final pulumi.Input<String?>? arn;
  /// Name or description of the Regex Match Set.
  final pulumi.Input<String?>? name;
  /// Regular expression pattern to search for in web requests, the location in requests to search, and other settings. See `regexMatchTuple` Block below for details.
  final pulumi.Input<List<RegexMatchSetRegexMatchTuple>?>? regexMatchTuples;

  /// Creates a new [RegexMatchSetState].
  /// [arn] ARN.
  /// [name] Name or description of the Regex Match Set.
  /// [regexMatchTuples] Regular expression pattern to search for in web requests, the location in requests to search, and other settings. See `regexMatchTuple` Block below for details.
  const RegexMatchSetState({
    this.arn,
    this.name,
    this.regexMatchTuples,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'name': ?name,
      'regexMatchTuples': ?pulumi.Input.mapOptionalInputValue<List<RegexMatchSetRegexMatchTuple>, List<Map<String, dynamic>>>(regexMatchTuples, (value) => pulumi.Input.encodeList<RegexMatchSetRegexMatchTuple, Map<String, dynamic>>(value, (value) => value.toMap())),
    };
  }

  factory RegexMatchSetState.fromMap(Map<String, dynamic> map) {
    return RegexMatchSetState(
      arn: (() { final guardedValue = map['arn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      regexMatchTuples: (() { final guardedValue = map['regexMatchTuples']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<RegexMatchSetRegexMatchTuple>(guardedValue, (value) => RegexMatchSetRegexMatchTuple.fromMap((value as Map).cast<String, dynamic>()))); })(),
    );
  }
}
