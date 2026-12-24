import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the state.
enum JobCollectionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled"),
  valueSuspended("Suspended"),
  valueDeleted("Deleted");

  static JobCollectionState fromValue(String value) => switch (value) {
    "Enabled" => .valueEnabled,
    "Disabled" => .valueDisabled,
    "Suspended" => .valueSuspended,
    "Deleted" => .valueDeleted,
    _ => throw ArgumentError('Unknown JobCollectionState value: $value'),
  };
}
