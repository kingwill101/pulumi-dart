// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'collection_vector_schema_dense_vector.dart';

class const CollectionVectorSchema({
  /// Message describing a dense vector field.
  /// Structure is documented below.
  final pulumi.Input<CollectionVectorSchemaDenseVector?>? denseVector,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> fieldName,

  /// Message describing a sparse vector field.
  final pulumi.Input<Map<String, dynamic>?>? sparseVector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'denseVector':
          ?pulumi.Input.mapOptionalInputValue<
            CollectionVectorSchemaDenseVector,
            Map<String, dynamic>
          >(denseVector, (value) => value.toMap()),
      'fieldName': fieldName,
      'sparseVector': ?sparseVector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      denseVector: pulumi.decodeOptionalObjectInput(
        map['denseVector'],
        CollectionVectorSchemaDenseVector.fromMap,
      ),
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
      sparseVector: pulumi.decodeOptionalInput(
        map['sparseVector'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
