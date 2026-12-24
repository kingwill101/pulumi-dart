import 'package:pulumi/pulumi.dart' as pulumi;

/// The verbosity level applied to traces emitted by trace policies.
enum Verbosity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVerbose("verbose"),
  valueInformation("information"),
  valueError("error");

  static Verbosity fromValue(String value) => switch (value) {
    "verbose" => .valueVerbose,
    "information" => .valueInformation,
    "error" => .valueError,
    _ => throw ArgumentError('Unknown Verbosity value: $value'),
  };
}
