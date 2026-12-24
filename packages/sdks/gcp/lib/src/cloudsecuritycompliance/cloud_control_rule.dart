// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_rule_cel_expression.dart';

class const CloudControlRule({
  /// A [CEL
  /// expression](https://cloud.google.com/certificate-authority-service/docs/using-cel).
  /// Structure is documented below.
  final pulumi.Input<CloudControlRuleCelExpression?>? celExpression,

  /// Description of the Rule. The maximum length is 2000 characters.
  final pulumi.Input<String?>? description,

  /// The functionality enabled by the Rule.
  required final pulumi.Input<List<String>> ruleActionTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'celExpression':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlRuleCelExpression,
            Map<String, dynamic>
          >(celExpression, (value) => value.toMap()),
      'description': ?description,
      'ruleActionTypes': ruleActionTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      celExpression: pulumi.decodeOptionalObjectInput(
        map['celExpression'],
        CloudControlRuleCelExpression.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ruleActionTypes: pulumi.decodeInput(
        map['ruleActionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
