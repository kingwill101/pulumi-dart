import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum IpamState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  createComplete("create-complete"),
  createFailed("create-failed"),
  createInProgress("create-in-progress"),
  deleteComplete("delete-complete"),
  deleteFailed("delete-failed"),
  deleteInProgress("delete-in-progress"),
  isolateComplete("isolate-complete"),
  isolateInProgress("isolate-in-progress"),
  modifyComplete("modify-complete"),
  modifyFailed("modify-failed"),
  modifyInProgress("modify-in-progress"),
  restoreInProgress("restore-in-progress");

  static IpamState fromValue(String value) => switch (value) {
    "create-complete" => .createComplete,
    "create-failed" => .createFailed,
    "create-in-progress" => .createInProgress,
    "delete-complete" => .deleteComplete,
    "delete-failed" => .deleteFailed,
    "delete-in-progress" => .deleteInProgress,
    "isolate-complete" => .isolateComplete,
    "isolate-in-progress" => .isolateInProgress,
    "modify-complete" => .modifyComplete,
    "modify-failed" => .modifyFailed,
    "modify-in-progress" => .modifyInProgress,
    "restore-in-progress" => .restoreInProgress,
    _ => throw ArgumentError('Unknown IpamState value: $value'),
  };
}
