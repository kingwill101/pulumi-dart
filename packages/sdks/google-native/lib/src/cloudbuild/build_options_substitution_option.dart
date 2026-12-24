import 'package:pulumi/pulumi.dart' as pulumi;

/// Option to specify behavior when there is an error in the substitution checks. NOTE: this is always set to ALLOW_LOOSE for triggered builds and cannot be overridden in the build configuration file.
enum BuildOptionsSubstitutionOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  mustMatch("MUST_MATCH"),
  allowLoose("ALLOW_LOOSE");

  static BuildOptionsSubstitutionOption fromValue(String value) =>
      switch (value) {
        "MUST_MATCH" => .mustMatch,
        "ALLOW_LOOSE" => .allowLoose,
        _ => throw ArgumentError(
          'Unknown BuildOptionsSubstitutionOption value: $value',
        ),
      };
}
