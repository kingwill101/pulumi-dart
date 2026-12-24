import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether OS Disk should be deleted or detached upon VM deletion. Possible values are: **Delete.** If this value is used, the OS disk is deleted when VM is deleted. **Detach.** If this value is used, the os disk is retained after VM is deleted. The default value is set to **Detach**. For an ephemeral OS Disk, the default value is set to **Delete**. The user cannot change the delete option for an ephemeral OS Disk.
enum DiskDeleteOptionTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("Delete"),
  detach("Detach");

  static DiskDeleteOptionTypes fromValue(String value) => switch (value) {
    "Delete" => .delete,
    "Detach" => .detach,
    _ => throw ArgumentError('Unknown DiskDeleteOptionTypes value: $value'),
  };
}
