// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A field in an index. The field_path describes which field is indexed, the value_mode describes how the field value is indexed.
class const GoogleFirestoreAdminV1beta2IndexFieldResponse({
  /// Indicates that this field supports operations on `array_value`s.
  required final pulumi.Input<String> arrayConfig,

  /// Can be __name__. For single field indexes, this must match the name of the field or may be omitted.
  required final pulumi.Input<String> fieldPath,

  /// Indicates that this field supports ordering by the specified order or comparing using =, &lt;, &lt;=, &gt;, &gt;=.
  required final pulumi.Input<String> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayConfig': arrayConfig,
      'fieldPath': fieldPath,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayConfig: pulumi.decodeInput(map['arrayConfig'], pulumi.decodeString),
      fieldPath: pulumi.decodeInput(map['fieldPath'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
    );
  }
}
