import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The mapping rule state
enum MappingRuleState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  enabled("ENABLED"),
  disabled("DISABLED"),
  deleted("DELETED");

  static MappingRuleState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    "DELETED" => .deleted,
    _ => throw ArgumentError('Unknown MappingRuleState value: $value'),
  };
}
