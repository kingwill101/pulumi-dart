import 'package:pulumi/pulumi.dart' as pulumi;

/// The operating system type required for the run.
enum OS(@override final String wireValue) implements pulumi.PulumiEnum<String> {
  valueWindows("Windows"),
  valueLinux("Linux");

  static OS fromValue(String value) => switch (value) {
    "Windows" => .valueWindows,
    "Linux" => .valueLinux,
    _ => throw ArgumentError('Unknown OS value: $value'),
  };
}
