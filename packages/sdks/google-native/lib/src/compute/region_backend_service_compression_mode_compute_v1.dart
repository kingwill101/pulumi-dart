import 'package:pulumi/pulumi.dart' as pulumi;

/// Compress text responses using Brotli or gzip compression, based on the client's Accept-Encoding header.
enum RegionBackendServiceCompressionModeComputeV1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  automatic("AUTOMATIC"),
  disabled("DISABLED");

  static RegionBackendServiceCompressionModeComputeV1 fromValue(String value) =>
      switch (value) {
        "AUTOMATIC" => .automatic,
        "DISABLED" => .disabled,
        _ => throw ArgumentError(
          'Unknown RegionBackendServiceCompressionModeComputeV1 value: $value',
        ),
      };
}
