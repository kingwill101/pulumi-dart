import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the API try-out feature is enabled or disabled. When enabled, users can try out the API by sending requests and viewing responses in API portal. When disabled, users cannot try out the API.
enum ApiPortalApiTryOutEnabledState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static ApiPortalApiTryOutEnabledState fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown ApiPortalApiTryOutEnabledState value: $value',
        ),
      };
}
