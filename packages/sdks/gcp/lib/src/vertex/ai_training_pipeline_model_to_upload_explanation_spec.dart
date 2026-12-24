// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineModelToUploadExplanationSpec({
  /// Metadata describing the Model's input and output for explanation. This field uses JSON data as a string.
  final pulumi.Input<String?>? metadata,

  /// Parameters that configure explaining of the Model's predictions. This field uses JSON data as a string.
  final pulumi.Input<String?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'metadata': ?metadata, 'parameters': ?parameters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
    );
  }
}
