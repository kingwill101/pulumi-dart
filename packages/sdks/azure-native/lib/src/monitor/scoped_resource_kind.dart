import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of scoped Azure monitor resource.
enum ScopedResourceKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  resource("Resource"),
  metrics("Metrics");

  static ScopedResourceKind fromValue(String value) => switch (value) {
    "Resource" => .resource,
    "Metrics" => .metrics,
    _ => throw ArgumentError('Unknown ScopedResourceKind value: $value'),
  };
}
