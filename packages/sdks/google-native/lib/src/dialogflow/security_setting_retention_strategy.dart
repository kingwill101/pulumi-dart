import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the retention behavior defined by SecuritySettings.RetentionStrategy.
enum SecuritySettingRetentionStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  retentionStrategyUnspecified("RETENTION_STRATEGY_UNSPECIFIED"),
  removeAfterConversation("REMOVE_AFTER_CONVERSATION");

  static SecuritySettingRetentionStrategy fromValue(String value) =>
      switch (value) {
        "RETENTION_STRATEGY_UNSPECIFIED" => .retentionStrategyUnspecified,
        "REMOVE_AFTER_CONVERSATION" => .removeAfterConversation,
        _ => throw ArgumentError(
          'Unknown SecuritySettingRetentionStrategy value: $value',
        ),
      };
}
