import 'package:pulumi/pulumi.dart' as pulumi;

/// The component name. Currently, the only allowable value is
/// Microsoft-Windows-Shell-Setup.
enum ComponentName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoftWindowsShellSetup("Microsoft-Windows-Shell-Setup");

  static ComponentName fromValue(String value) => switch (value) {
    "Microsoft-Windows-Shell-Setup" => .valueMicrosoftWindowsShellSetup,
    _ => throw ArgumentError('Unknown ComponentName value: $value'),
  };
}
