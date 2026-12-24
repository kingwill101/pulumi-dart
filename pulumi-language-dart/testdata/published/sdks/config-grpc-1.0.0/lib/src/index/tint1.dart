// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Tint1({
  final pulumi.Input<int?>? x,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'x': ?x,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x: pulumi.decodeOptionalInput(map['x'], pulumi.decodeInt),
    );
  }
}
