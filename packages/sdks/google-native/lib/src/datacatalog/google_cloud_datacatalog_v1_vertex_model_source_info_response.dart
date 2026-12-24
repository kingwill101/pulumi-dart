// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Detail description of the source information of a Vertex model.
class const GoogleCloudDatacatalogV1VertexModelSourceInfoResponse({
  /// If this Model is copy of another Model. If true then source_type pertains to the original.
  required final pulumi.Input<bool> copy,

  /// Type of the model source.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'copy': copy, 'sourceType': sourceType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copy: pulumi.decodeInput(map['copy'], pulumi.decodeBool),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
