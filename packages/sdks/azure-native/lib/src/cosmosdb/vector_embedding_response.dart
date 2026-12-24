// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a vector embedding. A vector embedding is used to define a vector field in the documents.
class const VectorEmbeddingResponse({
  /// Indicates the data type of vector.
  required final pulumi.Input<String> dataType,

  /// The number of dimensions in the vector.
  required final pulumi.Input<int> dimensions,

  /// The distance function to use for distance calculation in between vectors.
  required final pulumi.Input<String> distanceFunction,

  /// The path to the vector field in the document.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': dataType,
      'dimensions': dimensions,
      'distanceFunction': distanceFunction,
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      dimensions: pulumi.decodeInput(map['dimensions'], pulumi.decodeInt),
      distanceFunction: pulumi.decodeInput(
        map['distanceFunction'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
