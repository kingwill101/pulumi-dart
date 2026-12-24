import 'package:pulumi/pulumi.dart' as pulumi;

/// A field that lets you specify which SSL certificate type Hosting creates for your domain name. Spark plan custom domains only have access to the `GROUPED` cert type, while Blaze plan domains can select any option.
enum CustomDomainCertPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  temporary("TEMPORARY"),
  grouped("GROUPED"),
  projectGrouped("PROJECT_GROUPED"),
  dedicated("DEDICATED");

  static CustomDomainCertPreference fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "TEMPORARY" => .temporary,
    "GROUPED" => .grouped,
    "PROJECT_GROUPED" => .projectGrouped,
    "DEDICATED" => .dedicated,
    _ => throw ArgumentError(
      'Unknown CustomDomainCertPreference value: $value',
    ),
  };
}
