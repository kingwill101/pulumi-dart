// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ElementType({
  required final pulumi.Input<String> elementType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'elementType': elementType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      elementType: pulumi.decodeInput(map['elementType'], pulumi.decodeString),
    );
  }
}
