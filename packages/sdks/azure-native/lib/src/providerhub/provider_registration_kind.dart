import 'package:pulumi/pulumi.dart' as pulumi;

/// Provider registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
enum ProviderRegistrationKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  hybrid("Hybrid"),
  direct("Direct");

  static ProviderRegistrationKind fromValue(String value) => switch (value) {
    "Managed" => .managed,
    "Hybrid" => .hybrid,
    "Direct" => .direct,
    _ => throw ArgumentError('Unknown ProviderRegistrationKind value: $value'),
  };
}
