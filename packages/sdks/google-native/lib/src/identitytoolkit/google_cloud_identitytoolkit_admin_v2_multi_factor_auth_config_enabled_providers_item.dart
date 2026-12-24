import 'package:pulumi/pulumi.dart' as pulumi;

enum GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigEnabledProvidersItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  providerUnspecified("PROVIDER_UNSPECIFIED"),
  phoneSms("PHONE_SMS");

  static GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigEnabledProvidersItem
  fromValue(String value) => switch (value) {
    "PROVIDER_UNSPECIFIED" => .providerUnspecified,
    "PHONE_SMS" => .phoneSms,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIdentitytoolkitAdminV2MultiFactorAuthConfigEnabledProvidersItem value: $value',
    ),
  };
}
