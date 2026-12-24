// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_users_get_users_args_doc}
/// Arguments for getUsers.
/// {@endtemplate}
/// {@macro pulumi_index_get_users_get_users_args_doc}
class const GetUsersArgs({
  /// The employee identifiers assigned to the users by the organisation.
  final pulumi.Input<List<String>?>? employeeIds,

  /// Ignore missing users and return users that were found. The data source will still fail if no users are found. Cannot be specified with `returnAll`. Defaults to `false`.
  final pulumi.Input<bool?>? ignoreMissing,

  /// The email aliases of the users.
  ///
  /// &gt; **Note:** `mailNicknames` are not a unique identifier for users. If multiple users share the same `mailNickname`, all matching users will be returned.
  final pulumi.Input<List<String>?>? mailNicknames,

  /// The SMTP email addresses of the users.
  final pulumi.Input<List<String>?>? mails,

  /// The object IDs of the users.
  final pulumi.Input<List<String>?>? objectIds,

  /// When `true`, the data source will return all users. Cannot be used with `ignoreMissing`. Defaults to `false`.
  final pulumi.Input<bool?>? returnAll,

  /// The user principal names (UPNs) of the users.
  ///
  /// &gt; Either `returnAll`, or one of `userPrincipalNames`, `objectIds`, `mailNicknames`, `mails`, or `employeeIds` must be specified. These _may_ be specified as an empty list, in which case no results will be returned.
  final pulumi.Input<List<String>?>? userPrincipalNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'employeeIds': ?employeeIds,
      'ignoreMissing': ?ignoreMissing,
      'mailNicknames': ?mailNicknames,
      'mails': ?mails,
      'objectIds': ?objectIds,
      'returnAll': ?returnAll,
      'userPrincipalNames': ?userPrincipalNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      employeeIds: pulumi.decodeOptionalInput(
        map['employeeIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ignoreMissing: pulumi.decodeOptionalInput(
        map['ignoreMissing'],
        pulumi.decodeBool,
      ),
      mailNicknames: pulumi.decodeOptionalInput(
        map['mailNicknames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mails: pulumi.decodeOptionalInput(
        map['mails'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectIds: pulumi.decodeOptionalInput(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      returnAll: pulumi.decodeOptionalInput(
        map['returnAll'],
        pulumi.decodeBool,
      ),
      userPrincipalNames: pulumi.decodeOptionalInput(
        map['userPrincipalNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
