import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies an action for a newly unmanaged resource group.
enum UnmanageActionResourceGroupMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delete("delete"),
  detach("detach");

  static UnmanageActionResourceGroupMode fromValue(String value) =>
      switch (value) {
        "delete" => .delete,
        "detach" => .detach,
        _ => throw ArgumentError(
          'Unknown UnmanageActionResourceGroupMode value: $value',
        ),
      };
}
