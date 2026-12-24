import 'package:pulumi/pulumi.dart' as pulumi;

enum MonthOfYear(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueJanuary("January"),
  valueFebruary("February"),
  valueMarch("March"),
  valueApril("April"),
  valueMay("May"),
  valueJune("June"),
  valueJuly("July"),
  valueAugust("August"),
  valueSeptember("September"),
  valueOctober("October"),
  valueNovember("November"),
  valueDecember("December");

  static MonthOfYear fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "January" => .valueJanuary,
    "February" => .valueFebruary,
    "March" => .valueMarch,
    "April" => .valueApril,
    "May" => .valueMay,
    "June" => .valueJune,
    "July" => .valueJuly,
    "August" => .valueAugust,
    "September" => .valueSeptember,
    "October" => .valueOctober,
    "November" => .valueNovember,
    "December" => .valueDecember,
    _ => throw ArgumentError('Unknown MonthOfYear value: $value'),
  };
}
