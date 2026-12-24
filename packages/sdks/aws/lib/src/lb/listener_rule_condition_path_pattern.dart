// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleConditionPathPattern({
  /// List of regular expressions to compare against the request URL. The maximum length of each string is 128 characters. Conflicts with `values`.
  final pulumi.Input<List<String>?>? regexValues,

  /// List of path patterns to compare against the request URL. Maximum size of each pattern is 128 characters. Comparison is case-sensitive. Wildcard characters supported: * (matches 0 or more characters) and ? (matches exactly 1 character). Only one pattern needs to match for the condition to be satisfied. Path pattern is compared only to the path of the URL, not to its query string. To compare against the query string, use a `queryString` condition. Conflicts with `regexValues`.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'regexValues': ?regexValues, 'values': ?values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regexValues: pulumi.decodeOptionalInput(
        map['regexValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
