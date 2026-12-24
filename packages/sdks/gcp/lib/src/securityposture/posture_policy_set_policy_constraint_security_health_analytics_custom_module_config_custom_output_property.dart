// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'posture_policy_set_policy_constraint_security_health_analytics_custom_module_config_custom_output_property_value_expression.dart';

class const PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfigCustomOutputProperty({
  /// Name of the property for the custom output.
  required final pulumi.Input<String> name,

  /// The CEL expression for the custom output. A resource property can be
  /// specified to return the value of the property or a text string enclosed
  /// in quotation marks.
  /// Structure is documented below.
  final pulumi.Input<
    PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfigCustomOutputPropertyValueExpression?
  >?
  valueExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'valueExpression':
          ?pulumi.Input.mapOptionalInputValue<
            PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfigCustomOutputPropertyValueExpression,
            Map<String, dynamic>
          >(valueExpression, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      valueExpression: pulumi.decodeOptionalObjectInput(
        map['valueExpression'],
        PosturePolicySetPolicyConstraintSecurityHealthAnalyticsCustomModuleConfigCustomOutputPropertyValueExpression
            .fromMap,
      ),
    );
  }
}
