import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the selection type of the NIC.
enum VMNicSelection(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSelected("NotSelected"),
  valueSelectedByUser("SelectedByUser"),
  valueSelectedByDefault("SelectedByDefault"),
  valueSelectedByUserOverride("SelectedByUserOverride");

  static VMNicSelection fromValue(String value) => switch (value) {
    "NotSelected" => .valueNotSelected,
    "SelectedByUser" => .valueSelectedByUser,
    "SelectedByDefault" => .valueSelectedByDefault,
    "SelectedByUserOverride" => .valueSelectedByUserOverride,
    _ => throw ArgumentError('Unknown VMNicSelection value: $value'),
  };
}
