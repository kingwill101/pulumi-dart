// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDevEnvironmentIde({
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> runtime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'runtime': runtime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runtime: pulumi.decodeInput(map['runtime'], pulumi.decodeString),
    );
  }
}
