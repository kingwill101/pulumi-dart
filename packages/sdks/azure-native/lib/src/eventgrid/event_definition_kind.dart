import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of event type used.
enum EventDefinitionKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInline("Inline");

  static EventDefinitionKind fromValue(String value) => switch (value) {
    "Inline" => .valueInline,
    _ => throw ArgumentError('Unknown EventDefinitionKind value: $value'),
  };
}
