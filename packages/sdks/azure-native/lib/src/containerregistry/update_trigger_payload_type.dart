import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Payload body for Base image update triggers.
enum UpdateTriggerPayloadType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueToken("Token");

  static UpdateTriggerPayloadType fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "Token" => .valueToken,
    _ => throw ArgumentError('Unknown UpdateTriggerPayloadType value: $value'),
  };
}
