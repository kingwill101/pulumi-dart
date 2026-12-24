import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether this published application can be launched with command line arguments provided by the client, command line arguments specified at publish time, or no command line arguments at all.
enum CommandLineSetting(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDoNotAllow("DoNotAllow"),
  valueAllow("Allow"),
  valueRequire("Require");

  static CommandLineSetting fromValue(String value) => switch (value) {
    "DoNotAllow" => .valueDoNotAllow,
    "Allow" => .valueAllow,
    "Require" => .valueRequire,
    _ => throw ArgumentError('Unknown CommandLineSetting value: $value'),
  };
}
