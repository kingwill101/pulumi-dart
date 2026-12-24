import 'package:pulumi/pulumi.dart' as pulumi;

/// The signed services accessible with the account SAS. Possible values include: Blob (b), Queue (q), Table (t), File (f).
enum Services(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueB("b"),
  valueQ("q"),
  valueT("t"),
  valueF("f");

  static Services fromValue(String value) => switch (value) {
    "b" => .valueB,
    "q" => .valueQ,
    "t" => .valueT,
    "f" => .valueF,
    _ => throw ArgumentError('Unknown Services value: $value'),
  };
}
