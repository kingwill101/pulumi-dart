// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Define a match condition
class const RulesEngineMatchConditionResponse({
  /// Describes if this is negate condition or not
  final pulumi.Input<bool?>? negateCondition,

  /// Match values to match against. The operator will apply to each value in here with OR semantics. If any of them match the variable with the given operator this match condition is considered a match.
  required final pulumi.Input<List<String>> rulesEngineMatchValue,

  /// Match Variable
  required final pulumi.Input<String> rulesEngineMatchVariable,

  /// Describes operator to apply to the match condition.
  required final pulumi.Input<String> rulesEngineOperator,

  /// Name of selector in RequestHeader or RequestBody to be matched
  final pulumi.Input<String?>? selector,

  /// List of transforms
  final pulumi.Input<List<String>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'negateCondition': ?negateCondition,
      'rulesEngineMatchValue': rulesEngineMatchValue,
      'rulesEngineMatchVariable': rulesEngineMatchVariable,
      'rulesEngineOperator': rulesEngineOperator,
      'selector': ?selector,
      'transforms': ?transforms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      negateCondition: pulumi.decodeOptionalInput(
        map['negateCondition'],
        pulumi.decodeBool,
      ),
      rulesEngineMatchValue: pulumi.decodeInput(
        map['rulesEngineMatchValue'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      rulesEngineMatchVariable: pulumi.decodeInput(
        map['rulesEngineMatchVariable'],
        pulumi.decodeString,
      ),
      rulesEngineOperator: pulumi.decodeInput(
        map['rulesEngineOperator'],
        pulumi.decodeString,
      ),
      selector: pulumi.decodeOptionalInput(
        map['selector'],
        pulumi.decodeString,
      ),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
