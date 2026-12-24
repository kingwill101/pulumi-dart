// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_acl_access_control_policy_grant.dart';
import 'bucket_acl_access_control_policy_owner.dart';

class const BucketAclAccessControlPolicy({
  /// Set of `grant` configuration blocks. See below.
  final pulumi.Input<List<BucketAclAccessControlPolicyGrant>?>? grants,

  /// Configuration block for the bucket owner's display name and ID. See below.
  required final pulumi.Input<BucketAclAccessControlPolicyOwner> owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketAclAccessControlPolicyGrant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<
                  BucketAclAccessControlPolicyGrant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'owner':
          pulumi.Input.mapInputValue<
            BucketAclAccessControlPolicyOwner,
            Map<String, dynamic>
          >(owner, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketAclAccessControlPolicyGrant.fromMap,
        ),
      ),
      owner: pulumi.decodeObjectInput(
        map['owner'],
        BucketAclAccessControlPolicyOwner.fromMap,
      ),
    );
  }
}
