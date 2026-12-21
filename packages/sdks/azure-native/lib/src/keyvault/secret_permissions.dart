import 'package:pulumi/pulumi.dart' as pulumi;

enum SecretPermissions implements pulumi.PulumiEnum<String> {
  all("all"),
  get("get"),
  list("list"),
  set("set"),
  delete("delete"),
  backup("backup"),
  restore("restore"),
  recover("recover"),
  purge("purge");

  const SecretPermissions(this.wireValue);
  @override
  final String wireValue;

  static SecretPermissions fromValue(String value) {
    for (final item in SecretPermissions.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown SecretPermissions value: $value');
  }
}
