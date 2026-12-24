// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_user_groups_get_user_groups_args_doc}
/// Arguments for getUserGroups.
/// {@endtemplate}
/// {@macro pulumi_index_get_user_groups_get_user_groups_args_doc}
class const GetUserGroupsArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The sort order of returned user groups by name (ascending or descending).
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// A string used for searching for user groups containing that substring.
  final pulumi.Input<String?>? fuzzyName,

  /// ID of the user group to be fetched.
  final pulumi.Input<String?>? id,

  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Name of the user group to be fetched.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'fuzzyName': ?fuzzyName,
      'id': ?id,
      'maxItems': ?maxItems,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      fuzzyName: pulumi.decodeOptionalInput(
        map['fuzzyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
