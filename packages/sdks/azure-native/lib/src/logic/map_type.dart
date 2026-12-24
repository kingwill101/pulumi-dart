import 'package:pulumi/pulumi.dart' as pulumi;

/// The map type.
enum MapType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueXslt("Xslt"),
  valueXslt20("Xslt20"),
  valueXslt30("Xslt30"),
  valueLiquid("Liquid");

  static MapType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Xslt" => .valueXslt,
    "Xslt20" => .valueXslt20,
    "Xslt30" => .valueXslt30,
    "Liquid" => .valueLiquid,
    _ => throw ArgumentError('Unknown MapType value: $value'),
  };
}
