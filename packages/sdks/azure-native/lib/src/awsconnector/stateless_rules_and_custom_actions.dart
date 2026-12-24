// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_action.dart';
import 'stateless_rule.dart';

/// Definition of StatelessRulesAndCustomActions
class const StatelessRulesAndCustomActions({
  /// Property customActions
  final pulumi.Input<List<CustomAction>?>? customActions,

  /// Property statelessRules
  final pulumi.Input<List<StatelessRule>?>? statelessRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomAction>,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<CustomAction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'statelessRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatelessRule>,
            List<Map<String, dynamic>>
          >(
            statelessRules,
            (value) =>
                pulumi.Input.encodeList<StatelessRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActions: pulumi.decodeOptionalInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(value, CustomAction.fromMap),
      ),
      statelessRules: pulumi.decodeOptionalInput(
        map['statelessRules'],
        (value) => pulumi.decodeObjectList(value, StatelessRule.fromMap),
      ),
    );
  }
}
