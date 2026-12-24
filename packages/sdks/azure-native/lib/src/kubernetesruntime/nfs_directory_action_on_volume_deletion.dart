import 'package:pulumi/pulumi.dart' as pulumi;

/// The action to take when a NFS volume is deleted. Default is Delete
enum NfsDirectoryActionOnVolumeDeletion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("Delete"),
  retain("Retain");

  static NfsDirectoryActionOnVolumeDeletion fromValue(String value) =>
      switch (value) {
        "Delete" => .delete,
        "Retain" => .retain,
        _ => throw ArgumentError(
          'Unknown NfsDirectoryActionOnVolumeDeletion value: $value',
        ),
      };
}
