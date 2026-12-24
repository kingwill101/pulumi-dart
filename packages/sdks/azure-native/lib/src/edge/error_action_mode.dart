import 'package:pulumi/pulumi.dart' as pulumi;

/// Error action mode
enum ErrorActionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stopOnAnyFailure("stopOnAnyFailure"),
  stopOnNFailures("stopOnNFailures"),
  silentlyContinue("silentlyContinue");

  static ErrorActionMode fromValue(String value) => switch (value) {
    "stopOnAnyFailure" => .stopOnAnyFailure,
    "stopOnNFailures" => .stopOnNFailures,
    "silentlyContinue" => .silentlyContinue,
    _ => throw ArgumentError('Unknown ErrorActionMode value: $value'),
  };
}
