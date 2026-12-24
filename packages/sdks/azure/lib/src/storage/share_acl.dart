// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_acl_access_policy.dart';

class const ShareAcl({
  /// An `accessPolicy` block as defined below.
  final pulumi.Input<List<ShareAclAccessPolicy>?>? accessPolicies,

  /// The ID which should be used for this Shared Identifier.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ShareAclAccessPolicy>,
            List<Map<String, dynamic>>
          >(
            accessPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ShareAclAccessPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeOptionalInput(
        map['accessPolicies'],
        (value) => pulumi.decodeObjectList(value, ShareAclAccessPolicy.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
