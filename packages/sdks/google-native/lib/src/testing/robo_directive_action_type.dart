import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of action that Robo should perform on the specified element.
enum RoboDirectiveActionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionTypeUnspecified("ACTION_TYPE_UNSPECIFIED"),
  singleClick("SINGLE_CLICK"),
  enterText("ENTER_TEXT"),
  ignore("IGNORE");

  static RoboDirectiveActionType fromValue(String value) => switch (value) {
    "ACTION_TYPE_UNSPECIFIED" => .actionTypeUnspecified,
    "SINGLE_CLICK" => .singleClick,
    "ENTER_TEXT" => .enterText,
    "IGNORE" => .ignore,
    _ => throw ArgumentError('Unknown RoboDirectiveActionType value: $value'),
  };
}
