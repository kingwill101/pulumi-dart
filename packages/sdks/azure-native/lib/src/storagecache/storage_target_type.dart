import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the Storage Target.
enum StorageTargetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNfs3("nfs3"),
  valueClfs("clfs"),
  valueUnknown("unknown"),
  valueBlobNfs("blobNfs");

  static StorageTargetType fromValue(String value) => switch (value) {
    "nfs3" => .valueNfs3,
    "clfs" => .valueClfs,
    "unknown" => .valueUnknown,
    "blobNfs" => .valueBlobNfs,
    _ => throw ArgumentError('Unknown StorageTargetType value: $value'),
  };
}
