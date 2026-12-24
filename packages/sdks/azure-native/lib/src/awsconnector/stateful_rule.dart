// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header.dart';
import 'rule_option.dart';

/// Definition of StatefulRule
class const StatefulRule({
  /// Property action
  final pulumi.Input<dynamic>? action,

  /// Property header
  final pulumi.Input<Header?>? header,

  /// Property ruleOptions
  final pulumi.Input<List<RuleOption>?>? ruleOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'header':
          ?pulumi.Input.mapOptionalInputValue<Header, Map<String, dynamic>>(
            header,
            (value) => value.toMap(),
          ),
      'ruleOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleOption>,
            List<Map<String, dynamic>>
          >(
            ruleOptions,
            (value) =>
                pulumi.Input.encodeList<RuleOption, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      header: pulumi.decodeOptionalObjectInput(map['header'], Header.fromMap),
      ruleOptions: pulumi.decodeOptionalInput(
        map['ruleOptions'],
        (value) => pulumi.decodeObjectList(value, RuleOption.fromMap),
      ),
    );
  }
}
