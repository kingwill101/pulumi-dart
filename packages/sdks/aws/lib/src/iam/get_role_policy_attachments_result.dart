// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_role_policy_attachments_attached_policy.dart';

/// Result data returned by getRolePolicyAttachments.
class const GetRolePolicyAttachmentsResult({
  /// List of attached managed policies. See below.
  final List<GetRolePolicyAttachmentsAttachedPolicy>? attachedPolicies,
  final String? pathPrefix,
  final String? roleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachedPolicies': ?switch (attachedPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRolePolicyAttachmentsAttachedPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'pathPrefix': ?pathPrefix,
      'roleName': ?roleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachedPolicies: pulumi.decodeOptional(
        map['attachedPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRolePolicyAttachmentsAttachedPolicy.fromMap,
        ),
      ),
      pathPrefix: pulumi.decodeOptional(map['pathPrefix'], pulumi.decodeString),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
    );
  }
}
