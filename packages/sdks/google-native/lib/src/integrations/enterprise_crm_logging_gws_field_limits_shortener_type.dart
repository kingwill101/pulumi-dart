import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmLoggingGwsFieldLimitsShortenerType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  shortenerTypeUnspecified("SHORTENER_TYPE_UNSPECIFIED"),
  shorten("SHORTEN"),
  hash("HASH"),
  shortenWithHash("SHORTEN_WITH_HASH"),
  shortenEmail("SHORTEN_EMAIL"),
  shortenEmailWithHash("SHORTEN_EMAIL_WITH_HASH"),
  shortenDomain("SHORTEN_DOMAIN");

  static EnterpriseCrmLoggingGwsFieldLimitsShortenerType fromValue(
    String value,
  ) => switch (value) {
    "SHORTENER_TYPE_UNSPECIFIED" => .shortenerTypeUnspecified,
    "SHORTEN" => .shorten,
    "HASH" => .hash,
    "SHORTEN_WITH_HASH" => .shortenWithHash,
    "SHORTEN_EMAIL" => .shortenEmail,
    "SHORTEN_EMAIL_WITH_HASH" => .shortenEmailWithHash,
    "SHORTEN_DOMAIN" => .shortenDomain,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmLoggingGwsFieldLimitsShortenerType value: $value',
    ),
  };
}
