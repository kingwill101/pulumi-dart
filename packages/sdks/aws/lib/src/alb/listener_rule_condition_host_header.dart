// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ListenerRuleConditionHostHeader({
  /// List of regular expressions to compare against the host header. The maximum length of each string is 128 characters. Conflicts with `values`.
  final pulumi.Input<List<String>?>? regexValues,

  /// List of host header value patterns to match. Maximum size of each pattern is 128 characters. Comparison is case-insensitive. Wildcard characters supported: * (matches 0 or more characters) and ? (matches exactly 1 character). Only one pattern needs to match for the condition to be satisfied. To match host headers containing a non-standard port (for example, `example.com:8443`), use `regexValues`. Conflicts with `regexValues`.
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
