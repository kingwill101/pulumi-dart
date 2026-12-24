// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnterpriseCrmFrontendsEventbusProtoDoubleParameterArray({
  final pulumi.Input<List<double>?>? doubleValues,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'doubleValues': ?doubleValues};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      doubleValues: pulumi.decodeOptionalInput(
        map['doubleValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
    );
  }
}
