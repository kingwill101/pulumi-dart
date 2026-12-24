// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainRuleBasedMatchingMatchingRule({
  /// A single rule level of the `matchRules`. Configures how the rule-based matching process should match profiles.
  required final pulumi.Input<List<String>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'rules': rules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
