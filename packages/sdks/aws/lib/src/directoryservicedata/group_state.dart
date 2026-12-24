// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// ID of the Directory that's associated with the group.
  final pulumi.Input<String?>? directoryId,

  /// Distinguished name of the group.
  final pulumi.Input<String?>? distinguishedName,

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
  final pulumi.Input<String?>? samAccountName,

  /// Unique Security identifier (SID) of the group.
  final pulumi.Input<String?>? sid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'directoryId': ?directoryId,
      'distinguishedName': ?distinguishedName,
      'groupScope': ?groupScope,
      'groupType': ?groupType,
      'region': ?region,
      'samAccountName': ?samAccountName,
      'sid': ?sid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      distinguishedName: pulumi.decodeOptionalInput(
        map['distinguishedName'],
        pulumi.decodeString,
      ),
      groupScope: pulumi.decodeOptionalInput(
        map['groupScope'],
        pulumi.decodeString,
      ),
      groupType: pulumi.decodeOptionalInput(
        map['groupType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      samAccountName: pulumi.decodeOptionalInput(
        map['samAccountName'],
        pulumi.decodeString,
      ),
      sid: pulumi.decodeOptionalInput(map['sid'], pulumi.decodeString),
    );
  }
}
