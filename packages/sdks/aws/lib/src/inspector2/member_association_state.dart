// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MemberAssociation resources.
class const MemberAssociationState({
  /// ID of the account to associate
  final pulumi.Input<String?>? accountId,

  /// Account ID of the delegated administrator account
  final pulumi.Input<String?>? delegatedAdminAccountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of the member relationship
  final pulumi.Input<String?>? relationshipStatus,

  /// Date and time of the last update of the relationship
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'delegatedAdminAccountId': ?delegatedAdminAccountId,
      'region': ?region,
      'relationshipStatus': ?relationshipStatus,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      delegatedAdminAccountId: pulumi.decodeOptionalInput(
        map['delegatedAdminAccountId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      relationshipStatus: pulumi.decodeOptionalInput(
        map['relationshipStatus'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
