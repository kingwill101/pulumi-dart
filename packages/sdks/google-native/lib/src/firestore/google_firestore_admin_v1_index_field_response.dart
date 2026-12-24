// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_firestore_admin_v1_vector_config_response.dart';

/// A field in an index. The field_path describes which field is indexed, the value_mode describes how the field value is indexed.
class const GoogleFirestoreAdminV1IndexFieldResponse({
  /// Indicates that this field supports operations on `array_value`s.
  required final pulumi.Input<String> arrayConfig,

  /// Can be __name__. For single field indexes, this must match the name of the field or may be omitted.
  required final pulumi.Input<String> fieldPath,

  /// Indicates that this field supports ordering by the specified order or comparing using =, !=, &lt;, &lt;=, &gt;, &gt;=.
  required final pulumi.Input<String> order,

  /// Indicates that this field supports nearest neighbors and distance operations on vector.
  required final pulumi.Input<GoogleFirestoreAdminV1VectorConfigResponse>
  vectorConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arrayConfig': arrayConfig,
      'fieldPath': fieldPath,
      'order': order,
      'vectorConfig':
          pulumi.Input.mapInputValue<
            GoogleFirestoreAdminV1VectorConfigResponse,
            Map<String, dynamic>
          >(vectorConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arrayConfig: pulumi.decodeInput(map['arrayConfig'], pulumi.decodeString),
      fieldPath: pulumi.decodeInput(map['fieldPath'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      vectorConfig: pulumi.decodeObjectInput(
        map['vectorConfig'],
        GoogleFirestoreAdminV1VectorConfigResponse.fromMap,
      ),
    );
  }
}
