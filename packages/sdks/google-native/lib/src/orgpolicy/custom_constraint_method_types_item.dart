import 'package:pulumi/pulumi.dart' as pulumi;

enum CustomConstraintMethodTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  methodTypeUnspecified("METHOD_TYPE_UNSPECIFIED"),
  create("CREATE"),
  update("UPDATE"),
  delete("DELETE");

  static CustomConstraintMethodTypesItem fromValue(String value) =>
      switch (value) {
        "METHOD_TYPE_UNSPECIFIED" => .methodTypeUnspecified,
        "CREATE" => .create,
        "UPDATE" => .update,
        "DELETE" => .delete,
        _ => throw ArgumentError(
          'Unknown CustomConstraintMethodTypesItem value: $value',
        ),
      };
}
