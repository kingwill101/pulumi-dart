// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information that is specific to TfLite models.
class const TfLiteModelResponse({
  /// The AutoML model id referencing a model you created with the AutoML API. The name should have format 'projects//locations//models/' (This is the model resource name returned from the AutoML API)
  required final pulumi.Input<String> automlModel,

  /// The TfLite file containing the model. (Stored in Google Cloud). The gcs_tflite_uri should have form: gs://some-bucket/some-model.tflite Note: If you update the file in the original location, it is necessary to call UpdateModel for ML to pick up and validate the updated file.
  required final pulumi.Input<String> gcsTfliteUri,

  /// The size of the TFLite model
  required final pulumi.Input<String> sizeBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automlModel': automlModel,
      'gcsTfliteUri': gcsTfliteUri,
      'sizeBytes': sizeBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automlModel: pulumi.decodeInput(map['automlModel'], pulumi.decodeString),
      gcsTfliteUri: pulumi.decodeInput(
        map['gcsTfliteUri'],
        pulumi.decodeString,
      ),
      sizeBytes: pulumi.decodeInput(map['sizeBytes'], pulumi.decodeString),
    );
  }
}
