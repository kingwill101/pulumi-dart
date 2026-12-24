import 'package:pulumi/pulumi.dart' as pulumi;

/// The operation the trigger is associated with
enum TriggerOperation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAll("All"),
  valueCreate("Create"),
  valueUpdate("Update"),
  valueDelete("Delete"),
  valueReplace("Replace");

  static TriggerOperation fromValue(String value) => switch (value) {
    "All" => .valueAll,
    "Create" => .valueCreate,
    "Update" => .valueUpdate,
    "Delete" => .valueDelete,
    "Replace" => .valueReplace,
    _ => throw ArgumentError('Unknown TriggerOperation value: $value'),
  };
}
