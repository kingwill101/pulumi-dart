import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku name.
enum IntegrationAccountSkuName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueFree("Free"),
  valueBasic("Basic"),
  valueStandard("Standard");

  static IntegrationAccountSkuName fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Free" => .valueFree,
    "Basic" => .valueBasic,
    "Standard" => .valueStandard,
    _ => throw ArgumentError('Unknown IntegrationAccountSkuName value: $value'),
  };
}
