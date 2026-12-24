import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The redirect status code.
enum DomainRedirectType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  redirectTypeUnspecified("REDIRECT_TYPE_UNSPECIFIED"),
  movedPermanently("MOVED_PERMANENTLY");

  static DomainRedirectType fromValue(String value) => switch (value) {
    "REDIRECT_TYPE_UNSPECIFIED" => .redirectTypeUnspecified,
    "MOVED_PERMANENTLY" => .movedPermanently,
    _ => throw ArgumentError('Unknown DomainRedirectType value: $value'),
  };
}
