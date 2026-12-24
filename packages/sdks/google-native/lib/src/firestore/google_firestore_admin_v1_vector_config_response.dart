// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The index configuration to support vector search operations
class const GoogleFirestoreAdminV1VectorConfigResponse({
  /// The vector dimension this configuration applies to. The resulting index will only include vectors of this dimension, and can be used for vector search with the same dimension.
  required final pulumi.Input<int> dimension,

  /// Indicates the vector index is a flat index.
  required final pulumi.Input<Map<String, dynamic>> flat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dimension': dimension, 'flat': flat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeInt),
      flat: pulumi.decodeInput(
        map['flat'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
