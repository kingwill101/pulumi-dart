import 'package:pulumi/pulumi.dart' as pulumi;

/// Compress text responses using Brotli or gzip compression, based on the client's Accept-Encoding header.
enum BackendServiceCompressionModeComputeV1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatic("AUTOMATIC"),
  disabled("DISABLED");

  static BackendServiceCompressionModeComputeV1 fromValue(String value) =>
      switch (value) {
        "AUTOMATIC" => .automatic,
        "DISABLED" => .disabled,
        _ => throw ArgumentError(
          'Unknown BackendServiceCompressionModeComputeV1 value: $value',
        ),
      };
}
