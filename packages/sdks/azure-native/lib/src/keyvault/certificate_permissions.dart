import 'package:pulumi/pulumi.dart' as pulumi;

enum CertificatePermissions(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  all("all"),
  get("get"),
  list("list"),
  delete("delete"),
  create("create"),
  import("import"),
  update("update"),
  managecontacts("managecontacts"),
  getissuers("getissuers"),
  listissuers("listissuers"),
  setissuers("setissuers"),
  deleteissuers("deleteissuers"),
  manageissuers("manageissuers"),
  recover("recover"),
  purge("purge"),
  backup("backup"),
  restore("restore");

  static CertificatePermissions fromValue(String value) => switch (value) {
    "all" => .all,
    "get" => .get,
    "list" => .list,
    "delete" => .delete,
    "create" => .create,
    "import" => .import,
    "update" => .update,
    "managecontacts" => .managecontacts,
    "getissuers" => .getissuers,
    "listissuers" => .listissuers,
    "setissuers" => .setissuers,
    "deleteissuers" => .deleteissuers,
    "manageissuers" => .manageissuers,
    "recover" => .recover,
    "purge" => .purge,
    "backup" => .backup,
    "restore" => .restore,
    _ => throw ArgumentError('Unknown CertificatePermissions value: $value'),
  };
}
