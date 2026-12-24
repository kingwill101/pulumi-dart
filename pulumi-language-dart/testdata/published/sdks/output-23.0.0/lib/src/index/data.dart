// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Data({
  required final pulumi.Input<String> output,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'output': output,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      output: pulumi.decodeInput(map['output'], pulumi.decodeString),
    );
  }
}
