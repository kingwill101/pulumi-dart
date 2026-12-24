// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataMaskingEntity({
  /// Data masking mode.
  final pulumi.Input<dynamic>? mode,

  /// The name of an entity to mask (e.g. a name of a header or a query parameter).
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
