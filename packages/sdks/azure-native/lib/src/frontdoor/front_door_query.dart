import 'package:pulumi/pulumi.dart' as pulumi;

/// Treatment of URL query terms when forming the cache key.
enum FrontDoorQuery(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stripNone("StripNone"),
  stripAll("StripAll"),
  stripOnly("StripOnly"),
  stripAllExcept("StripAllExcept");

  static FrontDoorQuery fromValue(String value) => switch (value) {
    "StripNone" => .stripNone,
    "StripAll" => .stripAll,
    "StripOnly" => .stripOnly,
    "StripAllExcept" => .stripAllExcept,
    _ => throw ArgumentError('Unknown FrontDoorQuery value: $value'),
  };
}
