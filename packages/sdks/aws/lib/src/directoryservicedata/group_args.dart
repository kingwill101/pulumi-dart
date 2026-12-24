// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservicedata_group_group_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_directoryservicedata_group_group_args_doc}
class const GroupArgs({
  /// ID of the Directory that's associated with the group.
  required final pulumi.Input<String> directoryId,

  /// Scope of the AD group. Valid values are `DomainLocal`, `Global`, `Universal`, and `BuiltinLocal`. If omitted, the value is read from AWS. See [AD group scopes](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#group-scope) for scope restrictions.
  final pulumi.Input<String?>? groupScope,

  /// Type of the AD group. Valid values are `Distribution` and `Security`. If omitted, the value is read from AWS. See [AD group types](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#how-active-directory-security-groups-work).
  final pulumi.Input<String?>? groupType,

  /// Region where the group is managed. Defaults to the provider region.
  ///
  /// &gt; **Note:** Changes to `groupScope` and `groupType` in the same apply are sent to AWS as separate requests, with the scope updated first.
  final pulumi.Input<String?>? region,

  /// SAM account name of the group. Must be between 1 and 64 characters and must not contain any of the following characters: `: ; | = + " * ? &lt; &gt; / \ , [ ] @`.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> samAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': directoryId,
      'groupScope': ?groupScope,
      'groupType': ?groupType,
      'region': ?region,
      'samAccountName': samAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      groupScope: pulumi.decodeOptionalInput(
        map['groupScope'],
        pulumi.decodeString,
      ),
      groupType: pulumi.decodeOptionalInput(
        map['groupType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samAccountName: pulumi.decodeInput(
        map['samAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
