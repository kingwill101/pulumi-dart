import 'package:pulumi/pulumi.dart' as pulumi;

enum Logging(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stdout("stdout"),
  stderr("stderr"),
  stdoutAndStderr("stdoutAndStderr"),
  none("none");

  static Logging fromValue(String value) => switch (value) {
    "stdout" => .stdout,
    "stderr" => .stderr,
    "stdoutAndStderr" => .stdoutAndStderr,
    "none" => .none,
    _ => throw ArgumentError('Unknown Logging value: $value'),
  };
}
