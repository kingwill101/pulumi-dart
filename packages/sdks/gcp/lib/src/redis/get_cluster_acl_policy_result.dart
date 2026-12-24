// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_acl_policy_rule.dart';

/// Result data returned by getClusterAclPolicy.
class const GetClusterAclPolicyResult({
  final String? aclPolicyId,
  final String? deletionPolicy,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final String? project,
  final List<GetClusterAclPolicyRule>? rules,
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclPolicyId': ?aclPolicyId,
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'rules': ?switch (rules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetClusterAclPolicyRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclPolicyId: pulumi.decodeOptional(
        map['aclPolicyId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      rules: pulumi.decodeOptional(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetClusterAclPolicyRule.fromMap),
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
