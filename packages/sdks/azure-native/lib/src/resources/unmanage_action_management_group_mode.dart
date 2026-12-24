import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an action for a newly unmanaged resource management group.
enum UnmanageActionManagementGroupMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("delete"),
  detach("detach");

  static UnmanageActionManagementGroupMode fromValue(String value) =>
      switch (value) {
        "delete" => .delete,
        "detach" => .detach,
        _ => throw ArgumentError(
          'Unknown UnmanageActionManagementGroupMode value: $value',
        ),
      };
}
