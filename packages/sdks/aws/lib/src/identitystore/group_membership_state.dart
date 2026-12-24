// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering GroupMembership resources.
class const GroupMembershipState({
  /// Identifier for a group in the Identity Store.
  final pulumi.Input<String?>? groupId,

  /// Identity Store ID associated with the Single Sign-On Instance.
  final pulumi.Input<String?>? identityStoreId,

  /// Identifier for a user in the Identity Store.
  final pulumi.Input<String?>? memberId,

  /// Identifier of the newly created group membership in the Identity Store.
  final pulumi.Input<String?>? membershipId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupId': ?groupId,
      'identityStoreId': ?identityStoreId,
      'memberId': ?memberId,
      'membershipId': ?membershipId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      identityStoreId: pulumi.decodeOptionalInput(
        map['identityStoreId'],
        pulumi.decodeString,
      ),
      memberId: pulumi.decodeOptionalInput(
        map['memberId'],
        pulumi.decodeString,
      ),
      membershipId: pulumi.decodeOptionalInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
