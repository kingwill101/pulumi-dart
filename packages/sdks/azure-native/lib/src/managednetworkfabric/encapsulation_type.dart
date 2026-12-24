import 'package:pulumi/pulumi.dart' as pulumi;

/// Encapsulation Type that needs to be matched.
enum EncapsulationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueGTPv1("GTPv1");

  static EncapsulationType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "GTPv1" => .valueGTPv1,
    _ => throw ArgumentError('Unknown EncapsulationType value: $value'),
  };
}
