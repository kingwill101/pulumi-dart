// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_definition.dart';

/// Definition of StatelessRule
class const StatelessRule({
  /// Property priority
  final pulumi.Input<int?>? priority,

  /// Property ruleDefinition
  final pulumi.Input<RuleDefinition?>? ruleDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priority': ?priority,
      'ruleDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            RuleDefinition,
            Map<String, dynamic>
          >(ruleDefinition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      ruleDefinition: pulumi.decodeOptionalObjectInput(
        map['ruleDefinition'],
        RuleDefinition.fromMap,
      ),
    );
  }
}
