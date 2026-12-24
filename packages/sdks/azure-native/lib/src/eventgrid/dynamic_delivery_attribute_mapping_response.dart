// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic delivery attribute mapping details.
class const DynamicDeliveryAttributeMappingResponse({
  /// Name of the delivery attribute or header.
  final pulumi.Input<String?>? name,

  /// JSON path in the event which contains attribute value.
  final pulumi.Input<String?>? sourceField,

  /// Type of the delivery attribute or header name.
  /// Expected value is 'Dynamic'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'sourceField': ?sourceField,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceField: pulumi.decodeOptionalInput(
        map['sourceField'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
