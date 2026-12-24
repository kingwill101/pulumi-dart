import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an action for a newly unmanaged resource.
enum UnmanageActionResourceMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("delete"),
  detach("detach");

  static UnmanageActionResourceMode fromValue(String value) => switch (value) {
    "delete" => .delete,
    "detach" => .detach,
    _ => throw ArgumentError(
      'Unknown UnmanageActionResourceMode value: $value',
    ),
  };
}
