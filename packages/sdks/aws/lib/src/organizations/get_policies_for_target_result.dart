// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPoliciesForTarget.
class const GetPoliciesForTargetResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of all the policy IDs found.
  final List<String>? ids,
  final String? targetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'ids': ?ids,
      'targetId': ?targetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ids: pulumi.decodeOptional(
        map['ids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetId: pulumi.decodeOptional(map['targetId'], pulumi.decodeString),
    );
  }
}
