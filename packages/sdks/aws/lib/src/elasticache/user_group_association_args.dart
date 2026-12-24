// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_elasticache_user_group_association_user_group_association_args_doc}
/// The set of arguments for UserGroupAssociation.
/// {@endtemplate}
/// {@macro pulumi_elasticache_user_group_association_user_group_association_args_doc}
class const UserGroupAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the user group.
  required final pulumi.Input<String> userGroupId,

  /// ID of the user to associated with the user group.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'userGroupId': userGroupId,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      userGroupId: pulumi.decodeInput(map['userGroupId'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
