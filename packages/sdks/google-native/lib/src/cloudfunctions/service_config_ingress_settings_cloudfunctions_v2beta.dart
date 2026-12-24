import 'package:pulumi/pulumi.dart' as pulumi;

/// The ingress settings for the function, controlling what traffic can reach it.
enum ServiceConfigIngressSettingsCloudfunctionsV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  ingressSettingsUnspecified("INGRESS_SETTINGS_UNSPECIFIED"),
  allowAll("ALLOW_ALL"),
  allowInternalOnly("ALLOW_INTERNAL_ONLY"),
  allowInternalAndGclb("ALLOW_INTERNAL_AND_GCLB");

  static ServiceConfigIngressSettingsCloudfunctionsV2beta fromValue(
    String value,
  ) => switch (value) {
    "INGRESS_SETTINGS_UNSPECIFIED" => .ingressSettingsUnspecified,
    "ALLOW_ALL" => .allowAll,
    "ALLOW_INTERNAL_ONLY" => .allowInternalOnly,
    "ALLOW_INTERNAL_AND_GCLB" => .allowInternalAndGclb,
    _ => throw ArgumentError(
      'Unknown ServiceConfigIngressSettingsCloudfunctionsV2beta value: $value',
    ),
  };
}
