import 'package:pulumi/pulumi.dart' as pulumi;

/// The signed permissions for the service SAS. Possible values include: Read (r), Write (w), Delete (d), List (l), Add (a), Create (c), Update (u) and Process (p).
enum Permissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueR("r"),
  valueD("d"),
  valueW("w"),
  valueL("l"),
  valueA("a"),
  valueC("c"),
  valueU("u"),
  valueP("p");

  static Permissions fromValue(String value) => switch (value) {
    "r" => .valueR,
    "d" => .valueD,
    "w" => .valueW,
    "l" => .valueL,
    "a" => .valueA,
    "c" => .valueC,
    "u" => .valueU,
    "p" => .valueP,
    _ => throw ArgumentError('Unknown Permissions value: $value'),
  };
}
