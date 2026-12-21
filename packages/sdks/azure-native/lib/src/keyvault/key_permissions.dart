import 'package:pulumi/pulumi.dart' as pulumi;

enum KeyPermissions implements pulumi.PulumiEnum<String> {
  all("all"),
  encrypt("encrypt"),
  decrypt("decrypt"),
  wrapKey("wrapKey"),
  unwrapKey("unwrapKey"),
  sign("sign"),
  verify("verify"),
  get("get"),
  list("list"),
  create("create"),
  update("update"),
  import("import"),
  delete("delete"),
  backup("backup"),
  restore("restore"),
  recover("recover"),
  purge("purge"),
  release("release"),
  rotate("rotate"),
  getrotationpolicy("getrotationpolicy"),
  setrotationpolicy("setrotationpolicy");

  const KeyPermissions(this.wireValue);
  @override
  final String wireValue;

  static KeyPermissions fromValue(String value) {
    for (final item in KeyPermissions.values) {
      if (item.wireValue == value) {
        return item;
      }
    }
    throw ArgumentError('Unknown KeyPermissions value: $value');
  }
}
