// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'status_response.dart';

/// State common to all model types. Includes publishing and validation information.
class const ModelStateResponse({
  /// Indicates if this model has been published.
  required final pulumi.Input<bool> published,

  /// Indicates the latest validation error on the model if any. A model may have validation errors if there were problems during the model creation/update. e.g. in the case of a TfLiteModel, if a tflite model file was missing or in the wrong format. This field will be empty for valid models.
  required final pulumi.Input<StatusResponse> validationError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'published': published,
      'validationError':
          pulumi.Input.mapInputValue<StatusResponse, Map<String, dynamic>>(
            validationError,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      published: pulumi.decodeInput(map['published'], pulumi.decodeBool),
      validationError: pulumi.decodeObjectInput(
        map['validationError'],
        StatusResponse.fromMap,
      ),
    );
  }
}
