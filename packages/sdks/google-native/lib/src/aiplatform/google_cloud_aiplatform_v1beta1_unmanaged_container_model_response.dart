// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_model_container_spec_response.dart';
import 'google_cloud_aiplatform_v1beta1_predict_schemata_response.dart';

/// Contains model information necessary to perform batch prediction without requiring a full model import.
class const GoogleCloudAiplatformV1beta1UnmanagedContainerModelResponse({
  /// The path to the directory containing the Model artifact and any of its supporting files.
  required final pulumi.Input<String> artifactUri,

  /// Input only. The specification of the container that is to be used when deploying this Model.
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1ModelContainerSpecResponse
  >
  containerSpec,

  /// Contains the schemata used in Model's predictions and explanations
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1PredictSchemataResponse
  >
  predictSchemata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactUri': artifactUri,
      'containerSpec':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1ModelContainerSpecResponse,
            Map<String, dynamic>
          >(containerSpec, (value) => value.toMap()),
      'predictSchemata':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1PredictSchemataResponse,
            Map<String, dynamic>
          >(predictSchemata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactUri: pulumi.decodeInput(map['artifactUri'], pulumi.decodeString),
      containerSpec: pulumi.decodeObjectInput(
        map['containerSpec'],
        GoogleCloudAiplatformV1beta1ModelContainerSpecResponse.fromMap,
      ),
      predictSchemata: pulumi.decodeObjectInput(
        map['predictSchemata'],
        GoogleCloudAiplatformV1beta1PredictSchemataResponse.fromMap,
      ),
    );
  }
}
