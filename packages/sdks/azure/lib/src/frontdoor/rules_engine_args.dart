// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_engine_rule.dart';

/// {@template pulumi_frontdoor_rules_engine_rules_engine_args_doc}
/// The set of arguments for RulesEngine.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_rules_engine_rules_engine_args_doc}
class const RulesEngineArgs({
  /// Whether this Rules engine configuration is enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name of the Front Door instance. Changing this forces a new resource to be created.
  required final pulumi.Input<String> frontdoorName,

  /// The name of the Rules engine configuration. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `rule` block as defined below.
  final pulumi.Input<List<RulesEngineRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'frontdoorName': frontdoorName,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RulesEngineRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<RulesEngineRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frontdoorName: pulumi.decodeInput(
        map['frontdoorName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RulesEngineRule.fromMap),
      ),
    );
  }
}
