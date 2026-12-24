// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_engine_rule_response.dart';

/// A rules engine configuration containing a list of rules that will run to modify the runtime behavior of the request and response.
class const RulesEngineResponse({
  /// Resource ID.
  required final pulumi.Input<String> id,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// Resource status.
  required final pulumi.Input<String> resourceState,

  /// A list of rules that define a particular Rules Engine Configuration.
  final pulumi.Input<List<RulesEngineRuleResponse>?>? rules,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'resourceState': resourceState,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesEngineRuleResponse>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  RulesEngineRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceState: pulumi.decodeInput(
        map['resourceState'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, RulesEngineRuleResponse.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
