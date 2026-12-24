// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkersScriptsResultNamedHandler({
  /// The names of handlers exported as part of the named export.
  required final pulumi.Input<List<String>> handlers,

  /// The name of the export.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'handlers': handlers, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      handlers: pulumi.decodeInput(
        map['handlers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
