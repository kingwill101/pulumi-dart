// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoliciesPolicyPolicyQuery({
  /// The group that the policy applies to.
  required final pulumi.Input<String> group,

  /// The org unit that the policy applies to.
  required final pulumi.Input<String> orgUnit,

  /// The query that defines which entities the policy applies to.
  required final pulumi.Input<String> query,

  /// The sort order of the policy.
  required final pulumi.Input<double> sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': group,
      'orgUnit': orgUnit,
      'query': query,
      'sortOrder': sortOrder,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      orgUnit: pulumi.decodeInput(map['orgUnit'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      sortOrder: pulumi.decodeInput(map['sortOrder'], pulumi.decodeNumber),
    );
  }
}
