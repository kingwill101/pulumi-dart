import 'package:pulumi/pulumi.dart' as pulumi;

/// The file type of source file.
enum FileContentBufferFileTypeComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  bin("BIN"),
  undefined("UNDEFINED"),
  x509("X509");

  static FileContentBufferFileTypeComputeBeta fromValue(String value) =>
      switch (value) {
        "BIN" => .bin,
        "UNDEFINED" => .undefined,
        "X509" => .x509,
        _ => throw ArgumentError(
          'Unknown FileContentBufferFileTypeComputeBeta value: $value',
        ),
      };
}
