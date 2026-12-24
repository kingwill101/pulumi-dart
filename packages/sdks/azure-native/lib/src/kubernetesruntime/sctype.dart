import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the storage class.
enum SCType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  native("Native"),
  rWX("RWX"),
  blob("Blob"),
  nFS("NFS"),
  sMB("SMB");

  static SCType fromValue(String value) => switch (value) {
    "Native" => .native,
    "RWX" => .rWX,
    "Blob" => .blob,
    "NFS" => .nFS,
    "SMB" => .sMB,
    _ => throw ArgumentError('Unknown SCType value: $value'),
  };
}
