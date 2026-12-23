import 'package:pulumi/pulumi.dart' as pulumi;

enum CertificatePermissions implements pulumi.PulumiEnum<String> {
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

  const CertificatePermissions(this.wireValue);
  @override
  final String wireValue;

  static CertificatePermissions fromValue(String value) {
    for (final item in CertificatePermissions.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown CertificatePermissions value: $value');
  }
}
