import 'package:pulumi/pulumi.dart' as pulumi;

/// Strategy that defines how we do redaction.
enum SecuritySettingRedactionStrategyDialogflowV3beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  redactionStrategyUnspecified("REDACTION_STRATEGY_UNSPECIFIED"),
  redactWithService("REDACT_WITH_SERVICE");

  static SecuritySettingRedactionStrategyDialogflowV3beta1 fromValue(
    String value,
  ) => switch (value) {
    "REDACTION_STRATEGY_UNSPECIFIED" => .redactionStrategyUnspecified,
    "REDACT_WITH_SERVICE" => .redactWithService,
    _ => throw ArgumentError(
      'Unknown SecuritySettingRedactionStrategyDialogflowV3beta1 value: $value',
    ),
  };
}
