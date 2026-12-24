import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy that defines how we do redaction.
enum SecuritySettingRedactionStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  redactionStrategyUnspecified("REDACTION_STRATEGY_UNSPECIFIED"),
  redactWithService("REDACT_WITH_SERVICE");

  static SecuritySettingRedactionStrategy fromValue(String value) =>
      switch (value) {
        "REDACTION_STRATEGY_UNSPECIFIED" => .redactionStrategyUnspecified,
        "REDACT_WITH_SERVICE" => .redactWithService,
        _ => throw ArgumentError(
          'Unknown SecuritySettingRedactionStrategy value: $value',
        ),
      };
}
