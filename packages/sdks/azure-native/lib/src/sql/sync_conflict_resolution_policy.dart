import 'package:pulumi/pulumi.dart' as pulumi;

/// Conflict resolution policy of the sync group.
enum SyncConflictResolutionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHubWin("HubWin"),
  valueMemberWin("MemberWin");

  static SyncConflictResolutionPolicy fromValue(String value) =>
      switch (value) {
        "HubWin" => .valueHubWin,
        "MemberWin" => .valueMemberWin,
        _ => throw ArgumentError(
          'Unknown SyncConflictResolutionPolicy value: $value',
        ),
      };
}
