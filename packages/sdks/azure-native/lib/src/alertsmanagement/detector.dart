// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The detector information. By default this is not populated, unless it's specified in expandDetector
class const Detector({
  /// The detector id.
  required final pulumi.Input<String> id,

  /// The detector's parameters.'
  final pulumi.Input<Map<String, dynamic>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'parameters': ?parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
    );
  }
}
