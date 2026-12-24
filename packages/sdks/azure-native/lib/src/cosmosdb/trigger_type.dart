import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the Trigger
enum TriggerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePre("Pre"),
  valuePost("Post");

  static TriggerType fromValue(String value) => switch (value) {
    "Pre" => .valuePre,
    "Post" => .valuePost,
    _ => throw ArgumentError('Unknown TriggerType value: $value'),
  };
}
