// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThingGroupPropertiesAttributePayload({
  /// Key-value map.
  final pulumi.Input<Map<String, String>?>? attributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'attributes': ?attributes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
