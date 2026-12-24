// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_rule_cel_expression_resource_types_values.dart';

class const CloudControlRuleCelExpression({
  /// Logic expression in CEL language.
  /// The max length of the condition is 1000 characters.
  required final pulumi.Input<String> expression,

  /// A list of strings.
  /// Structure is documented below.
  final pulumi.Input<CloudControlRuleCelExpressionResourceTypesValues?>?
  resourceTypesValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': expression,
      'resourceTypesValues':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlRuleCelExpressionResourceTypesValues,
            Map<String, dynamic>
          >(resourceTypesValues, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      resourceTypesValues: pulumi.decodeOptionalObjectInput(
        map['resourceTypesValues'],
        CloudControlRuleCelExpressionResourceTypesValues.fromMap,
      ),
    );
  }
}
