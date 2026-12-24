import 'package:pulumi/pulumi.dart' as pulumi;

enum SecretPermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("all"),
  get("get"),
  list("list"),
  set("set"),
  delete("delete"),
  backup("backup"),
  restore("restore"),
  recover("recover"),
  purge("purge");

  static SecretPermissions fromValue(String value) => switch (value) {
    "all" => .all,
    "get" => .get,
    "list" => .list,
    "set" => .set,
    "delete" => .delete,
    "backup" => .backup,
    "restore" => .restore,
    "recover" => .recover,
    "purge" => .purge,
    _ => throw ArgumentError('Unknown SecretPermissions value: $value'),
  };
}
