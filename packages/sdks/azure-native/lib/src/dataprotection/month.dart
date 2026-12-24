import 'package:pulumi/pulumi.dart' as pulumi;

enum Month(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueApril("April"),
  valueAugust("August"),
  valueDecember("December"),
  valueFebruary("February"),
  valueJanuary("January"),
  valueJuly("July"),
  valueJune("June"),
  valueMarch("March"),
  valueMay("May"),
  valueNovember("November"),
  valueOctober("October"),
  valueSeptember("September");

  static Month fromValue(String value) => switch (value) {
    "April" => .valueApril,
    "August" => .valueAugust,
    "December" => .valueDecember,
    "February" => .valueFebruary,
    "January" => .valueJanuary,
    "July" => .valueJuly,
    "June" => .valueJune,
    "March" => .valueMarch,
    "May" => .valueMay,
    "November" => .valueNovember,
    "October" => .valueOctober,
    "September" => .valueSeptember,
    _ => throw ArgumentError('Unknown Month value: $value'),
  };
}
