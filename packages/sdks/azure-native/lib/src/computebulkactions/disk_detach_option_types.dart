import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the detach behavior to be used while detaching a disk or which is already in the process of detachment from the virtual machine. Supported values: ForceDetach. This feature is still in preview. To force-detach a data disk update toBeDetached to 'true' along with setting detachOption: 'ForceDetach'.
enum DiskDetachOptionTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  forceDetach("ForceDetach");

  static DiskDetachOptionTypes fromValue(String value) => switch (value) {
    "ForceDetach" => .forceDetach,
    _ => throw ArgumentError('Unknown DiskDetachOptionTypes value: $value'),
  };
}
