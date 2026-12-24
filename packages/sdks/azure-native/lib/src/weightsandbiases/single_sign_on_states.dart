import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the Single Sign On for the resource
enum SingleSignOnStates(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  initial("Initial"),
  enable("Enable"),
  disable("Disable");

  static SingleSignOnStates fromValue(String value) => switch (value) {
    "Initial" => .initial,
    "Enable" => .enable,
    "Disable" => .disable,
    _ => throw ArgumentError('Unknown SingleSignOnStates value: $value'),
  };
}
