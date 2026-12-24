// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Points to a DeployedModel.
class const GoogleCloudAiplatformV1beta1DeployedModelRefResponse({
  /// Immutable. An ID of a DeployedModel in the above Endpoint.
  required final pulumi.Input<String> deployedModelId,

  /// Immutable. A resource name of an Endpoint.
  required final pulumi.Input<String> endpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployedModelId': deployedModelId,
      'endpoint': endpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedModelId: pulumi.decodeInput(
        map['deployedModelId'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
    );
  }
}
