import 'package:pulumi/pulumi.dart' as pulumi;

/// This enumerates the possible sources of a disk's creation.
enum DiskCreateOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  empty("Empty"),
  attach("Attach"),
  fromImage("FromImage"),
  import("Import"),
  copy("Copy"),
  restore("Restore"),
  upload("Upload"),
  copyStart("CopyStart"),
  importSecure("ImportSecure"),
  uploadPreparedSecure("UploadPreparedSecure"),
  copyFromSanSnapshot("CopyFromSanSnapshot");

  static DiskCreateOption fromValue(String value) => switch (value) {
    "Empty" => .empty,
    "Attach" => .attach,
    "FromImage" => .fromImage,
    "Import" => .import,
    "Copy" => .copy,
    "Restore" => .restore,
    "Upload" => .upload,
    "CopyStart" => .copyStart,
    "ImportSecure" => .importSecure,
    "UploadPreparedSecure" => .uploadPreparedSecure,
    "CopyFromSanSnapshot" => .copyFromSanSnapshot,
    _ => throw ArgumentError('Unknown DiskCreateOption value: $value'),
  };
}
