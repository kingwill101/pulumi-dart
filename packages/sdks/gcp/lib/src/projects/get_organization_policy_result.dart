// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_organization_policy_boolean_policy.dart';
import 'get_organization_policy_list_policy.dart';
import 'get_organization_policy_restore_policy.dart';

/// Result data returned by getOrganizationPolicy.
class const GetOrganizationPolicyResult({
  final List<GetOrganizationPolicyBooleanPolicy>? booleanPolicies,
  final String? constraint,
  final String? deletionPolicy,
  final String? etag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetOrganizationPolicyListPolicy>? listPolicies,
  final String? project,
  final List<GetOrganizationPolicyRestorePolicy>? restorePolicies,
  final String? updateTime,
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'booleanPolicies': ?switch (booleanPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationPolicyBooleanPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'constraint': ?constraint,
      'deletionPolicy': ?deletionPolicy,
      'etag': ?etag,
      'id': ?id,
      'listPolicies': ?switch (listPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationPolicyListPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'restorePolicies': ?switch (restorePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOrganizationPolicyRestorePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'updateTime': ?updateTime,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      booleanPolicies: pulumi.decodeOptional(
        map['booleanPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationPolicyBooleanPolicy.fromMap,
        ),
      ),
      constraint: pulumi.decodeOptional(map['constraint'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      listPolicies: pulumi.decodeOptional(
        map['listPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationPolicyListPolicy.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      restorePolicies: pulumi.decodeOptional(
        map['restorePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOrganizationPolicyRestorePolicy.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
