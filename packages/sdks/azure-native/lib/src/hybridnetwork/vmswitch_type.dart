import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the VM switch.
enum VMSwitchType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueManagement("Management"),
  valueWan("Wan"),
  valueLan("Lan");

  static VMSwitchType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Management" => .valueManagement,
    "Wan" => .valueWan,
    "Lan" => .valueLan,
    _ => throw ArgumentError('Unknown VMSwitchType value: $value'),
  };
}
