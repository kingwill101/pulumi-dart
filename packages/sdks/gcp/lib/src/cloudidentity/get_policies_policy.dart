// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policies_policy_policy_query.dart';

class const GetPoliciesPolicy({
  /// The customer that the policy belongs to.
  required final pulumi.Input<String> customer,

  /// The resource name of the policy.
  required final pulumi.Input<String> name,

  /// A list containing the CEL query that defines which entities the policy applies to. Structure is documented below.
  required final pulumi.Input<List<GetPoliciesPolicyPolicyQuery>> policyQueries,

  /// The setting configured by this policy, represented as a JSON string.
  required final pulumi.Input<String> setting,

  /// The type of the policy.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer': customer,
      'name': name,
      'policyQueries':
          pulumi.Input.mapInputValue<
            List<GetPoliciesPolicyPolicyQuery>,
            List<Map<String, dynamic>>
          >(
            policyQueries,
            (value) =>
                pulumi.Input.encodeList<
                  GetPoliciesPolicyPolicyQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'setting': setting,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeInput(map['customer'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policyQueries: pulumi.decodeInput(
        map['policyQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPoliciesPolicyPolicyQuery.fromMap,
        ),
      ),
      setting: pulumi.decodeInput(map['setting'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
