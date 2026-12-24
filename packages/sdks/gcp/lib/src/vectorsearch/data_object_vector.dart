// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_object_vector_dense.dart';
import 'data_object_vector_sparse.dart';

class const DataObjectVector({
  /// A dense vector.
  /// Structure is documented below.
  final pulumi.Input<DataObjectVectorDense?>? dense,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> fieldName,

  /// A sparse vector.
  /// Structure is documented below.
  final pulumi.Input<DataObjectVectorSparse?>? sparse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dense':
          ?pulumi.Input.mapOptionalInputValue<
            DataObjectVectorDense,
            Map<String, dynamic>
          >(dense, (value) => value.toMap()),
      'fieldName': fieldName,
      'sparse':
          ?pulumi.Input.mapOptionalInputValue<
            DataObjectVectorSparse,
            Map<String, dynamic>
          >(sparse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dense: pulumi.decodeOptionalObjectInput(
        map['dense'],
        DataObjectVectorDense.fromMap,
      ),
      fieldName: pulumi.decodeInput(map['fieldName'], pulumi.decodeString),
      sparse: pulumi.decodeOptionalObjectInput(
        map['sparse'],
        DataObjectVectorSparse.fromMap,
      ),
    );
  }
}
