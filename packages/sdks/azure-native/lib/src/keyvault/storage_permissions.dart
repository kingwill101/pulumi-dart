import 'package:pulumi/pulumi.dart' as pulumi;

enum StoragePermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("all"),
  get("get"),
  list("list"),
  delete("delete"),
  set("set"),
  update("update"),
  regeneratekey("regeneratekey"),
  recover("recover"),
  purge("purge"),
  backup("backup"),
  restore("restore"),
  setsas("setsas"),
  listsas("listsas"),
  getsas("getsas"),
  deletesas("deletesas");

  static StoragePermissions fromValue(String value) => switch (value) {
    "all" => .all,
    "get" => .get,
    "list" => .list,
    "delete" => .delete,
    "set" => .set,
    "update" => .update,
    "regeneratekey" => .regeneratekey,
    "recover" => .recover,
    "purge" => .purge,
    "backup" => .backup,
    "restore" => .restore,
    "setsas" => .setsas,
    "listsas" => .listsas,
    "getsas" => .getsas,
    "deletesas" => .deletesas,
    _ => throw ArgumentError('Unknown StoragePermissions value: $value'),
  };
}
