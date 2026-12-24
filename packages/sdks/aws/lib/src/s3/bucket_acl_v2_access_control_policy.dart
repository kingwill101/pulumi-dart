// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_acl_v2_access_control_policy_grant.dart';
import 'bucket_acl_v2_access_control_policy_owner.dart';

class const BucketAclV2AccessControlPolicy({
  /// Set of `grant` configuration blocks. See below.
  final pulumi.Input<List<BucketAclV2AccessControlPolicyGrant>?>? grants,

  /// Configuration block for the bucket owner's display name and ID. See below.
  required final pulumi.Input<BucketAclV2AccessControlPolicyOwner> owner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketAclV2AccessControlPolicyGrant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<
                  BucketAclV2AccessControlPolicyGrant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'owner':
          pulumi.Input.mapInputValue<
            BucketAclV2AccessControlPolicyOwner,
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
          BucketAclV2AccessControlPolicyGrant.fromMap,
        ),
      ),
      owner: pulumi.decodeObjectInput(
        map['owner'],
        BucketAclV2AccessControlPolicyOwner.fromMap,
      ),
    );
  }
}
