// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains information about the original Model if this Model is a copy.
class const GoogleCloudAiplatformV1beta1ModelOriginalModelInfoResponse({
  /// The resource name of the Model this Model is a copy of, including the revision. Format: `projects/{project}/locations/{location}/models/{model_id}@{version_id}`
  required final pulumi.Input<String> model,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'model': model};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(model: pulumi.decodeInput(map['model'], pulumi.decodeString));
  }
}
