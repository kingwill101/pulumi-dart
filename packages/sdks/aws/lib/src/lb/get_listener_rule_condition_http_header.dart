// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleConditionHttpHeader({
  /// Name of the HTTP header to match.
  required final pulumi.Input<String> httpHeaderName,

  /// Set of regular expressions to compare against the request URL.
  required final pulumi.Input<List<String>> regexValues,

  /// Set of source IP addresses in CIDR format for Application Load Balancers
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpHeaderName': httpHeaderName,
      'regexValues': regexValues,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpHeaderName: pulumi.decodeInput(
        map['httpHeaderName'],
        pulumi.decodeString,
      ),
      regexValues: pulumi.decodeInput(
        map['regexValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
