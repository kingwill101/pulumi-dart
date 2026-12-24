import 'package:pulumi/pulumi.dart' as pulumi;

/// Sci mode enabled/disabled.
enum ExpressRouteLinkMacSecSciState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueEnabled("Enabled");

  static ExpressRouteLinkMacSecSciState fromValue(String value) =>
      switch (value) {
        "Disabled" => .valueDisabled,
        "Enabled" => .valueEnabled,
        _ => throw ArgumentError(
          'Unknown ExpressRouteLinkMacSecSciState value: $value',
        ),
      };
}
