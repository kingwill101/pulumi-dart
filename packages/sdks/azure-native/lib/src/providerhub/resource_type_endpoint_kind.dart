import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource type endpoint kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
enum ResourceTypeEndpointKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  direct("Direct");

  static ResourceTypeEndpointKind fromValue(String value) => switch (value) {
    "Managed" => .managed,
    "Direct" => .direct,
    _ => throw ArgumentError('Unknown ResourceTypeEndpointKind value: $value'),
  };
}
