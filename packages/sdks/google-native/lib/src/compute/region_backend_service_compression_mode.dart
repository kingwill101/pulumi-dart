import 'package:pulumi/pulumi.dart' as pulumi;

/// Compress text responses using Brotli or gzip compression, based on the client's Accept-Encoding header.
enum RegionBackendServiceCompressionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatic("AUTOMATIC"),
  disabled("DISABLED");

  static RegionBackendServiceCompressionMode fromValue(String value) =>
      switch (value) {
        "AUTOMATIC" => .automatic,
        "DISABLED" => .disabled,
        _ => throw ArgumentError(
          'Unknown RegionBackendServiceCompressionMode value: $value',
        ),
      };
}
