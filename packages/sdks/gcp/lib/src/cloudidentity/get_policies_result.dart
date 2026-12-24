// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_policies_policy.dart';

/// Result data returned by getPolicies.
class const GetPoliciesResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of Cloud Identity policies that match the filter (or all policies if no filter is provided). Structure is documented below.
  final List<GetPoliciesPolicy>? policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPoliciesPolicy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, GetPoliciesPolicy.fromMap),
      ),
    );
  }
}
