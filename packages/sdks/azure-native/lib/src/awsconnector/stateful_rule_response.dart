// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'header_response.dart';
import 'rule_option_response.dart';

/// Definition of StatefulRule
class const StatefulRuleResponse({
  /// Property action
  final pulumi.Input<String?>? action,

  /// Property header
  final pulumi.Input<HeaderResponse?>? header,

  /// Property ruleOptions
  final pulumi.Input<List<RuleOptionResponse>?>? ruleOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'header':
          ?pulumi.Input.mapOptionalInputValue<
            HeaderResponse,
            Map<String, dynamic>
          >(header, (value) => value.toMap()),
      'ruleOptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleOptionResponse>,
            List<Map<String, dynamic>>
          >(
            ruleOptions,
            (value) =>
                pulumi.Input.encodeList<
                  RuleOptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      header: pulumi.decodeOptionalObjectInput(
        map['header'],
        HeaderResponse.fromMap,
      ),
      ruleOptions: pulumi.decodeOptionalInput(
        map['ruleOptions'],
        (value) => pulumi.decodeObjectList(value, RuleOptionResponse.fromMap),
      ),
    );
  }
}
