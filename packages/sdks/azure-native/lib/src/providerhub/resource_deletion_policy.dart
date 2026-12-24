import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource deletion policy.
enum ResourceDeletionPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  cascadeDeleteAll("CascadeDeleteAll"),
  cascadeDeleteProxyOnlyChildren("CascadeDeleteProxyOnlyChildren");

  static ResourceDeletionPolicy fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "CascadeDeleteAll" => .cascadeDeleteAll,
    "CascadeDeleteProxyOnlyChildren" => .cascadeDeleteProxyOnlyChildren,
    _ => throw ArgumentError('Unknown ResourceDeletionPolicy value: $value'),
  };
}
