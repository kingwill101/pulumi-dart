// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IndexFieldVectorConfig({
  /// The resulting index will only include vectors of this dimension, and can be used for vector search
  /// with the same dimension.
  final pulumi.Input<int?>? dimension,

  /// Indicates the vector index is a flat index.
  final pulumi.Input<Map<String, dynamic>?>? flat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dimension': ?dimension, 'flat': ?flat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimension: pulumi.decodeOptionalInput(map['dimension'], pulumi.decodeInt),
      flat: pulumi.decodeOptionalInput(
        map['flat'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
