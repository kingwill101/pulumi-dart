import 'package:pulumi/pulumi.dart' as pulumi;

/// Either READ_ONLY, for allowing only read requests on the exported directory, or READ_WRITE, for allowing both read and write requests. The default is READ_WRITE.
enum NfsExportOptionsAccessMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  accessModeUnspecified("ACCESS_MODE_UNSPECIFIED"),
  readOnly("READ_ONLY"),
  readWrite("READ_WRITE");

  static NfsExportOptionsAccessMode fromValue(String value) => switch (value) {
    "ACCESS_MODE_UNSPECIFIED" => .accessModeUnspecified,
    "READ_ONLY" => .readOnly,
    "READ_WRITE" => .readWrite,
    _ => throw ArgumentError(
      'Unknown NfsExportOptionsAccessMode value: $value',
    ),
  };
}
