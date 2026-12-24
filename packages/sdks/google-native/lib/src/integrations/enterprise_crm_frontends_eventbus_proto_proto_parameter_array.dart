// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmFrontendsEventbusProtoProtoParameterArray({
  final pulumi.Input<List<Map<String, String>>?>? protoValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protoValues': ?protoValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protoValues: pulumi.decodeOptionalInput(
        map['protoValues'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
    );
  }
}
