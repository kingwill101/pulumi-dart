import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the log scrubbing config. Default value is Enabled.
enum WebApplicationFirewallScrubbingState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static WebApplicationFirewallScrubbingState fromValue(String value) =>
      switch (value) {
        "Enabled" => .enabled,
        "Disabled" => .disabled,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallScrubbingState value: $value',
        ),
      };
}
