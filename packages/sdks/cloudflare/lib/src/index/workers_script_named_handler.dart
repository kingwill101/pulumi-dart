// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptNamedHandler({
  /// The names of handlers exported as part of the named export.
  final pulumi.Input<List<String>?>? handlers,

  /// The name of the export.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'handlers': ?handlers, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      handlers: pulumi.decodeOptionalInput(
        map['handlers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
