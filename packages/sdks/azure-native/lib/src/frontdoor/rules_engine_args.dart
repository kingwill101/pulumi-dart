// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rules_engine_rule.dart';

/// {@template pulumi_frontdoor_rules_engine_args_doc}
/// The set of arguments for RulesEngine.
/// {@endtemplate}
/// {@macro pulumi_frontdoor_rules_engine_args_doc}
class const RulesEngineArgs({
  /// Name of the Front Door which is globally unique.
  required final pulumi.Input<String> frontDoorName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// A list of rules that define a particular Rules Engine Configuration.
  final pulumi.Input<List<RulesEngineRule>?>? rules,

  /// Name of the Rules Engine which is unique within the Front Door.
  final pulumi.Input<String?>? rulesEngineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frontDoorName': frontDoorName,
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
      'rulesEngineName': ?rulesEngineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frontDoorName: pulumi.decodeInput(
        map['frontDoorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, RulesEngineRule.fromMap),
      ),
      rulesEngineName: pulumi.decodeOptionalInput(
        map['rulesEngineName'],
        pulumi.decodeString,
      ),
    );
  }
}
