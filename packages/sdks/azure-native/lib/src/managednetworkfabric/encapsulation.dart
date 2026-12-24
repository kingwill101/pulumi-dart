import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of encapsulation.
enum Encapsulation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueGRE("GRE");

  static Encapsulation fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "GRE" => .valueGRE,
    _ => throw ArgumentError('Unknown Encapsulation value: $value'),
  };
}
