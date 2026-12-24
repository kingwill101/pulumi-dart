import 'package:pulumi/pulumi.dart' as pulumi;

enum RequestValidator(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueALL("ALL"),
  valuePARAMSONLY("PARAMS_ONLY"),
  valueBODYONLY("BODY_ONLY");

  static RequestValidator fromValue(String value) => switch (value) {
    "ALL" => .valueALL,
    "PARAMS_ONLY" => .valuePARAMSONLY,
    "BODY_ONLY" => .valueBODYONLY,
    _ => throw ArgumentError('Unknown RequestValidator value: $value'),
  };
}
