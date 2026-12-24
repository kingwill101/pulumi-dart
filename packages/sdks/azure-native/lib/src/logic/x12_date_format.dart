import 'package:pulumi/pulumi.dart' as pulumi;

/// The group header date format.
enum X12DateFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueCCYYMMDD("CCYYMMDD"),
  valueYYMMDD("YYMMDD");

  static X12DateFormat fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "CCYYMMDD" => .valueCCYYMMDD,
    "YYMMDD" => .valueYYMMDD,
    _ => throw ArgumentError('Unknown X12DateFormat value: $value'),
  };
}
