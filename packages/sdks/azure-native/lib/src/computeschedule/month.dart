import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of the months available selection in a gregorian calendar
enum Month(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  january("January"),
  february("February"),
  march("March"),
  april("April"),
  may("May"),
  june("June"),
  july("July"),
  august("August"),
  september("September"),
  october("October"),
  november("November"),
  december("December"),
  all("All");

  static Month fromValue(String value) => switch (value) {
    "January" => .january,
    "February" => .february,
    "March" => .march,
    "April" => .april,
    "May" => .may,
    "June" => .june,
    "July" => .july,
    "August" => .august,
    "September" => .september,
    "October" => .october,
    "November" => .november,
    "December" => .december,
    "All" => .all,
    _ => throw ArgumentError('Unknown Month value: $value'),
  };
}
