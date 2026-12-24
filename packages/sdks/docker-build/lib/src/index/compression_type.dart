import 'package:pulumi/pulumi.dart' as pulumi;

enum CompressionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueGzip("gzip"),
  valueEstargz("estargz"),
  valueZstd("zstd");

  static CompressionType fromValue(String value) => switch (value) {
    "gzip" => .valueGzip,
    "estargz" => .valueEstargz,
    "zstd" => .valueZstd,
    _ => throw ArgumentError('Unknown CompressionType value: $value'),
  };
}
