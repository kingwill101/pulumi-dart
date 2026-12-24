import 'package:pulumi/pulumi.dart' as pulumi;

enum WebhookGroup(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stacks("stacks"),
  deployments("deployments"),
  environments("environments");

  static WebhookGroup fromValue(String value) => switch (value) {
    "stacks" => .stacks,
    "deployments" => .deployments,
    "environments" => .environments,
    _ => throw ArgumentError('Unknown WebhookGroup value: $value'),
  };
}
