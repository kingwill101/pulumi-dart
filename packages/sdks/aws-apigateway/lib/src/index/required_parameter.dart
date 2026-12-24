// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RequiredParameter({
  final pulumi.Input<String?>? in_,
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'in': ?in_, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      in_: pulumi.decodeOptionalInput(map['in'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
