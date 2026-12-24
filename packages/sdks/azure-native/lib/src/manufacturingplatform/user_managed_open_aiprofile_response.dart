// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties related to User Managed OpenAI Resource
class const UserManagedOpenAIProfileResponse({
  /// Embedding Model Deployment Name
  required final pulumi.Input<String> embeddingModelDeploymentName,

  /// Embedding Model Type
  required final pulumi.Input<String> embeddingModelType,

  /// GPT Model Deployment Name
  required final pulumi.Input<String> gptModelDeploymentName,

  /// Resource Id of OpenAI Resource
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'embeddingModelDeploymentName': embeddingModelDeploymentName,
      'embeddingModelType': embeddingModelType,
      'gptModelDeploymentName': gptModelDeploymentName,
      'id': id,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      embeddingModelDeploymentName: pulumi.decodeInput(
        map['embeddingModelDeploymentName'],
        pulumi.decodeString,
      ),
      embeddingModelType: pulumi.decodeInput(
        map['embeddingModelType'],
        pulumi.decodeString,
      ),
      gptModelDeploymentName: pulumi.decodeInput(
        map['gptModelDeploymentName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
    );
  }
}
