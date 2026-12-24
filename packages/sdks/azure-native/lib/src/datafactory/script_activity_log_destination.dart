import 'package:pulumi/pulumi.dart' as pulumi;

/// The destination of logs. Type: string.
enum ScriptActivityLogDestination(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  activityOutput("ActivityOutput"),
  externalStore("ExternalStore");

  static ScriptActivityLogDestination fromValue(String value) =>
      switch (value) {
        "ActivityOutput" => .activityOutput,
        "ExternalStore" => .externalStore,
        _ => throw ArgumentError(
          'Unknown ScriptActivityLogDestination value: $value',
        ),
      };
}
