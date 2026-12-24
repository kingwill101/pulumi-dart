import 'package:pulumi/pulumi.dart' as pulumi;

/// The signed services accessible with the service SAS. Possible values include: Blob (b), Container (c), File (f), Share (s).
enum SignedResource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueB("b"),
  valueC("c"),
  valueF("f"),
  valueS("s");

  static SignedResource fromValue(String value) => switch (value) {
    "b" => .valueB,
    "c" => .valueC,
    "f" => .valueF,
    "s" => .valueS,
    _ => throw ArgumentError('Unknown SignedResource value: $value'),
  };
}
