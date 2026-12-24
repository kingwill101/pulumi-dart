// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ServiceBackendPort is the service port being referenced.
class const ServiceBackendPortPatch({
  /// name is the name of the port on the Service. This is a mutually exclusive setting with "Number".
  final pulumi.Input<String?>? name,

  /// number is the numerical port number (e.g. 80) on the Service. This is a mutually exclusive setting with "Name".
  final pulumi.Input<int?>? number,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'number': ?number};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      number: pulumi.decodeOptionalInput(map['number'], pulumi.decodeInt),
    );
  }
}
