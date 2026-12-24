import 'package:pulumi/pulumi.dart' as pulumi;

/// Level of the logs to be collected.
enum LogCollectionLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueError("Error"),
  valueVerbose("Verbose");

  static LogCollectionLevel fromValue(String value) => switch (value) {
    "Error" => .valueError,
    "Verbose" => .valueVerbose,
    _ => throw ArgumentError('Unknown LogCollectionLevel value: $value'),
  };
}
