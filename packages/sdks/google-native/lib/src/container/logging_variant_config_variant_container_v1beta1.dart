import 'package:pulumi/pulumi.dart' as pulumi;

/// Logging variant deployed on nodes.
enum LoggingVariantConfigVariantContainerV1beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  variantUnspecified("VARIANT_UNSPECIFIED"),
  default_("DEFAULT"),
  maxThroughput("MAX_THROUGHPUT");

  static LoggingVariantConfigVariantContainerV1beta1 fromValue(String value) =>
      switch (value) {
        "VARIANT_UNSPECIFIED" => .variantUnspecified,
        "DEFAULT" => .default_,
        "MAX_THROUGHPUT" => .maxThroughput,
        _ => throw ArgumentError(
          'Unknown LoggingVariantConfigVariantContainerV1beta1 value: $value',
        ),
      };
}
