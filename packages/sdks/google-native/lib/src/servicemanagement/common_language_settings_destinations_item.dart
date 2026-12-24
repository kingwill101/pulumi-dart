import 'package:pulumi/pulumi.dart' as pulumi;

enum CommonLanguageSettingsDestinationsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  clientLibraryDestinationUnspecified("CLIENT_LIBRARY_DESTINATION_UNSPECIFIED"),
  github("GITHUB"),
  packageManager("PACKAGE_MANAGER");

  static CommonLanguageSettingsDestinationsItem fromValue(String value) =>
      switch (value) {
        "CLIENT_LIBRARY_DESTINATION_UNSPECIFIED" =>
          .clientLibraryDestinationUnspecified,
        "GITHUB" => .github,
        "PACKAGE_MANAGER" => .packageManager,
        _ => throw ArgumentError(
          'Unknown CommonLanguageSettingsDestinationsItem value: $value',
        ),
      };
}
