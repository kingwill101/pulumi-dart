// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'match_variable_response.dart';

/// Define match conditions.
class const MatchConditionResponse({
  /// Match value.
  required final pulumi.Input<List<String>> matchValues,

  /// List of match variables.
  required final pulumi.Input<List<MatchVariableResponse>> matchVariables,

  /// Whether this is negate condition or not.
  final pulumi.Input<bool?>? negationConditon,

  /// The operator to be matched.
  required final pulumi.Input<String> operator,

  /// List of transforms.
  final pulumi.Input<List<String>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValues': matchValues,
      'matchVariables':
          pulumi.Input.mapInputValue<
            List<MatchVariableResponse>,
            List<Map<String, dynamic>>
          >(
            matchVariables,
            (value) =>
                pulumi.Input.encodeList<
                  MatchVariableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'negationConditon': ?negationConditon,
      'operator': operator,
      'transforms': ?transforms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValues: pulumi.decodeInput(
        map['matchValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchVariables: pulumi.decodeInput(
        map['matchVariables'],
        (value) =>
            pulumi.decodeObjectList(value, MatchVariableResponse.fromMap),
      ),
      negationConditon: pulumi.decodeOptionalInput(
        map['negationConditon'],
        pulumi.decodeBool,
      ),
      operator: pulumi.decodeInput(map['operator'], pulumi.decodeString),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
