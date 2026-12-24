// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a deployment binding a specific model family to a user-defined deployment name for chat inference.
class const ChatModelDeploymentPropertiesResponse({
  /// Model format as published by the provider. Verify supported formats per region using the Model Catalog API.
  required final pulumi.Input<String> modelFormat,

  /// Canonical provider model name available in the selected region. Verify supported values per region using the Model Catalog API.
  required final pulumi.Input<String> modelName,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'modelFormat': modelFormat,
      'modelName': modelName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modelFormat: pulumi.decodeInput(map['modelFormat'], pulumi.decodeString),
      modelName: pulumi.decodeInput(map['modelName'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
