// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAgentPlatformRegionsRegion({
  /// Inference URL for the model
  required final pulumi.Input<String> inferenceUrl,

  /// Region where the model is deployed
  required final pulumi.Input<String> region,

  /// Indicates if the model serves batch requests
  required final pulumi.Input<bool> servesBatch,

  /// Indicates if the model serves inference requests
  required final pulumi.Input<bool> servesInference,

  /// Streaming inference URL for the model
  required final pulumi.Input<String> streamInferenceUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inferenceUrl': inferenceUrl,
      'region': region,
      'servesBatch': servesBatch,
      'servesInference': servesInference,
      'streamInferenceUrl': streamInferenceUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inferenceUrl: pulumi.decodeInput(
        map['inferenceUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      servesBatch: pulumi.decodeInput(map['servesBatch'], pulumi.decodeBool),
      servesInference: pulumi.decodeInput(
        map['servesInference'],
        pulumi.decodeBool,
      ),
      streamInferenceUrl: pulumi.decodeInput(
        map['streamInferenceUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
