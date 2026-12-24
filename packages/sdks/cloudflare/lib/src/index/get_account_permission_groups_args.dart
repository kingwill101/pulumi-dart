// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_account_permission_groups_get_account_permission_groups_args_doc}
/// Arguments for getAccountPermissionGroups.
/// {@endtemplate}
/// {@macro pulumi_index_get_account_permission_groups_get_account_permission_groups_args_doc}
class const GetAccountPermissionGroupsArgs({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// ID of the permission group to be fetched.
  final pulumi.Input<String?>? id,

  /// Label of the permission group to be fetched.
  final pulumi.Input<String?>? label,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Name of the permission group to be fetched.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'label': ?label,
      'maxItems': ?maxItems,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
