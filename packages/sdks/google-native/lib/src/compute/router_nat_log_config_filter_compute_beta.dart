import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify the desired filtering of logs on this NAT. If unspecified, logs are exported for all connections handled by this NAT. This option can take one of the following values: - ERRORS_ONLY: Export logs only for connection failures. - TRANSLATIONS_ONLY: Export logs only for successful connections. - ALL: Export logs for all connections, successful and unsuccessful.
enum RouterNatLogConfigFilterComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("ALL"),
  errorsOnly("ERRORS_ONLY"),
  translationsOnly("TRANSLATIONS_ONLY");

  static RouterNatLogConfigFilterComputeBeta fromValue(String value) =>
      switch (value) {
        "ALL" => .all,
        "ERRORS_ONLY" => .errorsOnly,
        "TRANSLATIONS_ONLY" => .translationsOnly,
        _ => throw ArgumentError(
          'Unknown RouterNatLogConfigFilterComputeBeta value: $value',
        ),
      };
}
