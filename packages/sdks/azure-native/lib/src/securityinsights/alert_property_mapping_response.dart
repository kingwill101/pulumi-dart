// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A single alert property mapping to override
class const AlertPropertyMappingResponse({
  /// The V3 alert property
  final pulumi.Input<String?>? alertProperty,

  /// the column name to use to override this property
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alertProperty': ?alertProperty, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertProperty: pulumi.decodeOptionalInput(
        map['alertProperty'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
