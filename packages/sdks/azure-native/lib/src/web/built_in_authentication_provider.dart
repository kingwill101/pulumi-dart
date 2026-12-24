import 'package:pulumi/pulumi.dart' as pulumi;

/// The default authentication provider to use when multiple providers are configured.
/// This setting is only needed if multiple providers are configured and the unauthenticated client
/// action is set to "RedirectToLoginPage".
enum BuiltInAuthenticationProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAzureActiveDirectory("AzureActiveDirectory"),
  valueFacebook("Facebook"),
  valueGoogle("Google"),
  valueMicrosoftAccount("MicrosoftAccount"),
  valueTwitter("Twitter"),
  valueGithub("Github");

  static BuiltInAuthenticationProvider fromValue(String value) =>
      switch (value) {
        "AzureActiveDirectory" => .valueAzureActiveDirectory,
        "Facebook" => .valueFacebook,
        "Google" => .valueGoogle,
        "MicrosoftAccount" => .valueMicrosoftAccount,
        "Twitter" => .valueTwitter,
        "Github" => .valueGithub,
        _ => throw ArgumentError(
          'Unknown BuiltInAuthenticationProvider value: $value',
        ),
      };
}
