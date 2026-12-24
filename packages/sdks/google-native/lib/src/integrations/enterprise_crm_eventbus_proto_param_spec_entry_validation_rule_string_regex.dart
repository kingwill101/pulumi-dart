// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rule used to validate strings.
class const EnterpriseCrmEventbusProtoParamSpecEntryValidationRuleStringRegex({
  /// Whether the regex matcher is applied exclusively (if true, matching values will be rejected).
  final pulumi.Input<bool?>? exclusive,

  /// The regex applied to the input value(s).
  final pulumi.Input<String?>? regex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exclusive': ?exclusive, 'regex': ?regex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusive: pulumi.decodeOptionalInput(
        map['exclusive'],
        pulumi.decodeBool,
      ),
      regex: pulumi.decodeOptionalInput(map['regex'], pulumi.decodeString),
    );
  }
}
