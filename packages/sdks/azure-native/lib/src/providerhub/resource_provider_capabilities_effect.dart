import 'package:pulumi/pulumi.dart' as pulumi;

/// The effect.
enum ResourceProviderCapabilitiesEffect(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  allow("Allow"),
  disallow("Disallow");

  static ResourceProviderCapabilitiesEffect fromValue(String value) =>
      switch (value) {
        "NotSpecified" => .notSpecified,
        "Allow" => .allow,
        "Disallow" => .disallow,
        _ => throw ArgumentError(
          'Unknown ResourceProviderCapabilitiesEffect value: $value',
        ),
      };
}
