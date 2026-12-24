import 'package:pulumi/pulumi.dart' as pulumi;

/// The file type of source file.
enum FileContentBufferFileType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bin("BIN"),
  undefined("UNDEFINED"),
  x509("X509");

  static FileContentBufferFileType fromValue(String value) => switch (value) {
    "BIN" => .bin,
    "UNDEFINED" => .undefined,
    "X509" => .x509,
    _ => throw ArgumentError('Unknown FileContentBufferFileType value: $value'),
  };
}
