// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyTemplateOrRule({
  /// ARN of the rule.
  final pulumi.Input<String?>? ruleIdentifier,

  /// ARN of the template.
  final pulumi.Input<String?>? templateIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleIdentifier': ?ruleIdentifier,
      'templateIdentifier': ?templateIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleIdentifier: pulumi.decodeOptionalInput(
        map['ruleIdentifier'],
        pulumi.decodeString,
      ),
      templateIdentifier: pulumi.decodeOptionalInput(
        map['templateIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
