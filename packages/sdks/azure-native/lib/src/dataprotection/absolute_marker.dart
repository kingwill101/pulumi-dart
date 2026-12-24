import 'package:pulumi/pulumi.dart' as pulumi;

enum AbsoluteMarker(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAllBackup("AllBackup"),
  valueFirstOfDay("FirstOfDay"),
  valueFirstOfMonth("FirstOfMonth"),
  valueFirstOfWeek("FirstOfWeek"),
  valueFirstOfYear("FirstOfYear");

  static AbsoluteMarker fromValue(String value) => switch (value) {
    "AllBackup" => .valueAllBackup,
    "FirstOfDay" => .valueFirstOfDay,
    "FirstOfMonth" => .valueFirstOfMonth,
    "FirstOfWeek" => .valueFirstOfWeek,
    "FirstOfYear" => .valueFirstOfYear,
    _ => throw ArgumentError('Unknown AbsoluteMarker value: $value'),
  };
}
