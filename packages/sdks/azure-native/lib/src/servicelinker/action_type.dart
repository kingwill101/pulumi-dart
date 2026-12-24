import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates public network solution. If enable, enable public network access of target service with best try. Default is enable. If optOut, opt out public network access configuration.
enum ActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnable("enable"),
  valueOptOut("optOut");

  static ActionType fromValue(String value) => switch (value) {
    "enable" => .valueEnable,
    "optOut" => .valueOptOut,
    _ => throw ArgumentError('Unknown ActionType value: $value'),
  };
}
