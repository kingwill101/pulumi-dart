// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_acl_access_policy.dart';

class const GetShareAcl({
  /// An `accessPolicy` block as defined below.
  required final pulumi.Input<List<GetShareAclAccessPolicy>> accessPolicies,

  /// The ID which should be used for this Shared Identifier.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicies':
          pulumi.Input.mapInputValue<
            List<GetShareAclAccessPolicy>,
            List<Map<String, dynamic>>
          >(
            accessPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  GetShareAclAccessPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicies: pulumi.decodeInput(
        map['accessPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetShareAclAccessPolicy.fromMap),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
