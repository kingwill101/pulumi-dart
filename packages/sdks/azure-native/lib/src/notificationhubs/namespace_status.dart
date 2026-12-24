import 'package:pulumi/pulumi.dart' as pulumi;

/// Namespace status.
enum NamespaceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  created("Created"),
  creating("Creating"),
  suspended("Suspended"),
  deleting("Deleting");

  static NamespaceStatus fromValue(String value) => switch (value) {
    "Created" => .created,
    "Creating" => .creating,
    "Suspended" => .suspended,
    "Deleting" => .deleting,
    _ => throw ArgumentError('Unknown NamespaceStatus value: $value'),
  };
}
