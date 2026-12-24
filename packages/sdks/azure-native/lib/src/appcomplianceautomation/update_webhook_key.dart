import 'package:pulumi/pulumi.dart' as pulumi;

/// whether to update webhookKey.
enum UpdateWebhookKey(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  true_("true"),
  false_("false");

  static UpdateWebhookKey fromValue(String value) => switch (value) {
    "true" => .true_,
    "false" => .false_,
    _ => throw ArgumentError('Unknown UpdateWebhookKey value: $value'),
  };
}
