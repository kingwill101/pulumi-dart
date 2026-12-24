import 'package:pulumi/pulumi.dart' as pulumi;

/// Extension. Example: NoExtension | NPB.
enum Extension(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNoExtension("NoExtension"),
  valueNPB("NPB");

  static Extension fromValue(String value) => switch (value) {
    "NoExtension" => .valueNoExtension,
    "NPB" => .valueNPB,
    _ => throw ArgumentError('Unknown Extension value: $value'),
  };
}
