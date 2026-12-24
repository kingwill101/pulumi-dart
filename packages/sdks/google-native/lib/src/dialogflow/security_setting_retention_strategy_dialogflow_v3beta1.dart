import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the retention behavior defined by SecuritySettings.RetentionStrategy.
enum SecuritySettingRetentionStrategyDialogflowV3beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  retentionStrategyUnspecified("RETENTION_STRATEGY_UNSPECIFIED"),
  removeAfterConversation("REMOVE_AFTER_CONVERSATION");

  static SecuritySettingRetentionStrategyDialogflowV3beta1 fromValue(
    String value,
  ) => switch (value) {
    "RETENTION_STRATEGY_UNSPECIFIED" => .retentionStrategyUnspecified,
    "REMOVE_AFTER_CONVERSATION" => .removeAfterConversation,
    _ => throw ArgumentError(
      'Unknown SecuritySettingRetentionStrategyDialogflowV3beta1 value: $value',
    ),
  };
}
