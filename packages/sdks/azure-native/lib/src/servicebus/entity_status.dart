import 'package:pulumi/pulumi.dart' as pulumi;

/// Enumerates the possible values for the status of a messaging entity.
enum EntityStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("Active"),
  valueDisabled("Disabled"),
  valueRestoring("Restoring"),
  valueSendDisabled("SendDisabled"),
  valueReceiveDisabled("ReceiveDisabled"),
  valueCreating("Creating"),
  valueDeleting("Deleting"),
  valueRenaming("Renaming"),
  valueUnknown("Unknown");

  static EntityStatus fromValue(String value) => switch (value) {
    "Active" => .valueActive,
    "Disabled" => .valueDisabled,
    "Restoring" => .valueRestoring,
    "SendDisabled" => .valueSendDisabled,
    "ReceiveDisabled" => .valueReceiveDisabled,
    "Creating" => .valueCreating,
    "Deleting" => .valueDeleting,
    "Renaming" => .valueRenaming,
    "Unknown" => .valueUnknown,
    _ => throw ArgumentError('Unknown EntityStatus value: $value'),
  };
}
