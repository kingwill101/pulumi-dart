// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policy_policy_query.dart';

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// The customer that the policy belongs to.
  final String? customer,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name of the policy.
  final String? name,

  /// A list containing the CEL query that defines which entities the policy applies to. Structure is documented below.
  final List<GetPolicyPolicyQuery>? policyQueries,

  /// The setting configured by this policy, represented as a JSON string.
  final String? setting,

  /// The type of the policy.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customer': ?customer,
      'id': ?id,
      'name': ?name,
      'policyQueries': ?switch (policyQueries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPolicyPolicyQuery, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'setting': ?setting,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customer: pulumi.decodeOptional(map['customer'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyQueries: pulumi.decodeOptional(
        map['policyQueries'],
        (value) => pulumi.decodeObjectList(value, GetPolicyPolicyQuery.fromMap),
      ),
      setting: pulumi.decodeOptional(map['setting'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
