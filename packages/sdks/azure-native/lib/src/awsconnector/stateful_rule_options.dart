// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of StatefulRuleOptions
class const StatefulRuleOptions({
  /// Property ruleOrder
  final pulumi.Input<dynamic>? ruleOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleOrder': ?ruleOrder};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleOrder: pulumi.decodeOptionalInput(map['ruleOrder'], (value) => value),
    );
  }
}
