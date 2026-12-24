import 'package:pulumi/pulumi.dart' as pulumi;

/// The redirect type the rule will use when redirecting traffic.
enum FrontDoorRedirectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  moved("Moved"),
  found("Found"),
  temporaryRedirect("TemporaryRedirect"),
  permanentRedirect("PermanentRedirect");

  static FrontDoorRedirectType fromValue(String value) => switch (value) {
    "Moved" => .moved,
    "Found" => .found,
    "TemporaryRedirect" => .temporaryRedirect,
    "PermanentRedirect" => .permanentRedirect,
    _ => throw ArgumentError('Unknown FrontDoorRedirectType value: $value'),
  };
}
