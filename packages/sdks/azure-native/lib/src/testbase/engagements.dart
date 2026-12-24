import 'package:pulumi/pulumi.dart' as pulumi;

enum Engagements(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMVI("MVI"),
  valueMVP("MVP"),
  valueSUVP("SUVP"),
  valueMAPP("MAPP"),
  valueOther("Other");

  static Engagements fromValue(String value) => switch (value) {
    "MVI" => .valueMVI,
    "MVP" => .valueMVP,
    "SUVP" => .valueSUVP,
    "MAPP" => .valueMAPP,
    "Other" => .valueOther,
    _ => throw ArgumentError('Unknown Engagements value: $value'),
  };
}
