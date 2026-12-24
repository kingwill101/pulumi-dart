import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource type registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
enum ResourceTypeRegistrationKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  managed("Managed"),
  hybrid("Hybrid"),
  direct("Direct");

  static ResourceTypeRegistrationKind fromValue(String value) =>
      switch (value) {
        "Managed" => .managed,
        "Hybrid" => .hybrid,
        "Direct" => .direct,
        _ => throw ArgumentError(
          'Unknown ResourceTypeRegistrationKind value: $value',
        ),
      };
}
