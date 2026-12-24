// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_orgpolicy_v2_policy_spec_policy_rule_string_values_response.dart';
import 'google_type_expr_response.dart';

/// A rule used to express this policy.
class const GoogleCloudOrgpolicyV2PolicySpecPolicyRuleResponse({
  /// Setting this to true means that all values are allowed. This field can be set only in policies for list constraints.
  required final pulumi.Input<bool> allowAll,

  /// A condition which determines whether this rule is used in the evaluation of the policy. When set, the `expression` field in the `Expr' must include from 1 to 10 subexpressions, joined by the "||" or "&&" operators. Each subexpression must be of the form "resource.matchTag('/tag_key_short_name, 'tag_value_short_name')". or "resource.matchTagId('tagKeys/key_id', 'tagValues/value_id')". where key_name and value_name are the resource names for Label Keys and Values. These names are available from the Tag Manager Service. An example expression is: "resource.matchTag('123456789/environment, 'prod')". or "resource.matchTagId('tagKeys/123', 'tagValues/456')".
  required final pulumi.Input<GoogleTypeExprResponse> condition,

  /// Setting this to true means that all values are denied. This field can be set only in policies for list constraints.
  required final pulumi.Input<bool> denyAll,

  /// If `true`, then the policy is enforced. If `false`, then any configuration is acceptable. This field can be set only in policies for boolean constraints.
  required final pulumi.Input<bool> enforce,

  /// List of values to be used for this policy rule. This field can be set only in policies for list constraints.
  required final pulumi.Input<
    GoogleCloudOrgpolicyV2PolicySpecPolicyRuleStringValuesResponse
  >
  values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAll': allowAll,
      'condition':
          pulumi.Input.mapInputValue<
            GoogleTypeExprResponse,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'denyAll': denyAll,
      'enforce': enforce,
      'values':
          pulumi.Input.mapInputValue<
            GoogleCloudOrgpolicyV2PolicySpecPolicyRuleStringValuesResponse,
            Map<String, dynamic>
          >(values, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAll: pulumi.decodeInput(map['allowAll'], pulumi.decodeBool),
      condition: pulumi.decodeObjectInput(
        map['condition'],
        GoogleTypeExprResponse.fromMap,
      ),
      denyAll: pulumi.decodeInput(map['denyAll'], pulumi.decodeBool),
      enforce: pulumi.decodeInput(map['enforce'], pulumi.decodeBool),
      values: pulumi.decodeObjectInput(
        map['values'],
        GoogleCloudOrgpolicyV2PolicySpecPolicyRuleStringValuesResponse.fromMap,
      ),
    );
  }
}
