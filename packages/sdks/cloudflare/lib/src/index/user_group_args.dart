// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_group_policy.dart';

/// {@template pulumi_index_user_group_user_group_args_doc}
/// The set of arguments for UserGroup.
/// {@endtemplate}
/// {@macro pulumi_index_user_group_user_group_args_doc}
class const UserGroupArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Name of the User group.
  required final pulumi.Input<String> name,

  /// Policies attached to the User group
  final pulumi.Input<List<UserGroupPolicy>?>? policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'name': name,
      'policies':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserGroupPolicy>,
            List<Map<String, dynamic>>
          >(
            policies,
            (value) =>
                pulumi.Input.encodeList<UserGroupPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptionalInput(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, UserGroupPolicy.fromMap),
      ),
    );
  }
}
