import 'package:pulumi/pulumi.dart' as pulumi;

enum ClientClassificationSource(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueNative("Native"),
  valueRecommended("Recommended"),
  valueMIP("MIP");

  static ClientClassificationSource fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Native" => .valueNative,
    "Recommended" => .valueRecommended,
    "MIP" => .valueMIP,
    _ => throw ArgumentError(
      'Unknown ClientClassificationSource value: $value',
    ),
  };
}
