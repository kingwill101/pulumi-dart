import 'package:pulumi/pulumi.dart' as pulumi;

/// Logging variant deployed on nodes.
enum LoggingVariantConfigVariant(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  variantUnspecified("VARIANT_UNSPECIFIED"),
  default_("DEFAULT"),
  maxThroughput("MAX_THROUGHPUT");

  static LoggingVariantConfigVariant fromValue(String value) => switch (value) {
    "VARIANT_UNSPECIFIED" => .variantUnspecified,
    "DEFAULT" => .default_,
    "MAX_THROUGHPUT" => .maxThroughput,
    _ => throw ArgumentError(
      'Unknown LoggingVariantConfigVariant value: $value',
    ),
  };
}
