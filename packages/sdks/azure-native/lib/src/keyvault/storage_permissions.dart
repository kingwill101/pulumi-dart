import 'package:pulumi/pulumi.dart' as pulumi;

enum StoragePermissions implements pulumi.PulumiEnum<String> {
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

  const StoragePermissions(this.wireValue);
  @override
  final String wireValue;

  static StoragePermissions fromValue(String value) {
    for (final item in StoragePermissions.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown StoragePermissions value: $value');
  }
}
