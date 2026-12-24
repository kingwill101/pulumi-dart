import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the log scrubbing config. Default value is Enabled.
enum WebApplicationFirewallScrubbingState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static WebApplicationFirewallScrubbingState fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown WebApplicationFirewallScrubbingState value: $value',
        ),
      };
}
