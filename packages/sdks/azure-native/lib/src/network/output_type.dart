import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection monitor output destination type. Currently, only "Workspace" is supported.
enum OutputType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWorkspace("Workspace");

  static OutputType fromValue(String value) => switch (value) {
    "Workspace" => .valueWorkspace,
    _ => throw ArgumentError('Unknown OutputType value: $value'),
  };
}
