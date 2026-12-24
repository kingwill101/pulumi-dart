import 'package:pulumi/pulumi.dart' as pulumi;

enum IntegrationPassthroughBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWhenNoMatch("when_no_match"),
  valueWhenNoTemplates("when_no_templates"),
  valueNever("never");

  static IntegrationPassthroughBehavior fromValue(String value) =>
      switch (value) {
        "when_no_match" => .valueWhenNoMatch,
        "when_no_templates" => .valueWhenNoTemplates,
        "never" => .valueNever,
        _ => throw ArgumentError(
          'Unknown IntegrationPassthroughBehavior value: $value',
        ),
      };
}
