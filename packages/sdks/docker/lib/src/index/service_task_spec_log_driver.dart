// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecLogDriver({
  /// The logging driver to use
  required final pulumi.Input<String> name,

  /// The options for the logging driver
  final pulumi.Input<Map<String, String>?>? options,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'options': ?options};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptionalInput(
        map['options'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
