// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_group_filter.dart';

/// {@template pulumi_index_get_user_group_get_user_group_args_doc}
/// Arguments for getUserGroup.
/// {@endtemplate}
/// {@macro pulumi_index_get_user_group_get_user_group_args_doc}
class const GetUserGroupArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<GetUserGroupFilter?>? filter,

  /// User Group identifier tag.
  final pulumi.Input<String?>? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            GetUserGroupFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        GetUserGroupFilter.fromMap,
      ),
      userGroupId: pulumi.decodeOptionalInput(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
