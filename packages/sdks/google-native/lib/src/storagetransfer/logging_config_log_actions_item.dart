import 'package:pulumi/pulumi.dart' as pulumi;

enum LoggingConfigLogActionsItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loggableActionUnspecified("LOGGABLE_ACTION_UNSPECIFIED"),
  find("FIND"),
  delete("DELETE"),
  copy("COPY");

  static LoggingConfigLogActionsItem fromValue(String value) => switch (value) {
    "LOGGABLE_ACTION_UNSPECIFIED" => .loggableActionUnspecified,
    "FIND" => .find,
    "DELETE" => .delete,
    "COPY" => .copy,
    _ => throw ArgumentError(
      'Unknown LoggingConfigLogActionsItem value: $value',
    ),
  };
}
