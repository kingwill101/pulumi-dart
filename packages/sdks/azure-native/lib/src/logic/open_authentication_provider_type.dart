import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of provider for OAuth.
enum OpenAuthenticationProviderType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAAD("AAD");

  static OpenAuthenticationProviderType fromValue(String value) =>
      switch (value) {
        "AAD" => .valueAAD,
        _ => throw ArgumentError(
          'Unknown OpenAuthenticationProviderType value: $value',
        ),
      };
}
