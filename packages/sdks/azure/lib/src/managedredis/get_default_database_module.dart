// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDefaultDatabaseModule({
  /// The configuration options for the module.
  required final pulumi.Input<String> args,

  /// The name of the Managed Redis instance.
  required final pulumi.Input<String> name,

  /// The version of the module.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'args': args, 'name': name, 'version': version};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(map['args'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
