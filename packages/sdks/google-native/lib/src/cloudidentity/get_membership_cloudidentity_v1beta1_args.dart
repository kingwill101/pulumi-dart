// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudidentity_v1beta1_get_membership_cloudidentity_v1beta1_args_doc}
/// Arguments for getMembership.
/// {@endtemplate}
/// {@macro pulumi_cloudidentity_v1beta1_get_membership_cloudidentity_v1beta1_args_doc}
class const GetMembershipCloudidentityV1beta1Args({
  required final pulumi.Input<String> groupId,
  required final pulumi.Input<String> membershipId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groupId': groupId, 'membershipId': membershipId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeInput(map['groupId'], pulumi.decodeString),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
    );
  }
}
