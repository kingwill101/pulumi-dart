import 'package:pulumi/pulumi.dart' as pulumi;

enum LoggingConfigLogActionStatesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loggableActionStateUnspecified("LOGGABLE_ACTION_STATE_UNSPECIFIED"),
  succeeded("SUCCEEDED"),
  failed("FAILED");

  static LoggingConfigLogActionStatesItem fromValue(String value) =>
      switch (value) {
        "LOGGABLE_ACTION_STATE_UNSPECIFIED" => .loggableActionStateUnspecified,
        "SUCCEEDED" => .succeeded,
        "FAILED" => .failed,
        _ => throw ArgumentError(
          'Unknown LoggingConfigLogActionStatesItem value: $value',
        ),
      };
}
