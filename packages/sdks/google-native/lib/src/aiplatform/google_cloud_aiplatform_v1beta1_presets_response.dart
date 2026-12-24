// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Preset configuration for example-based explanations
class const GoogleCloudAiplatformV1beta1PresetsResponse({
  /// The modality of the uploaded model, which automatically configures the distance measurement and feature normalization for the underlying example index and queries. If your model does not precisely fit one of these types, it is okay to choose the closest type.
  required final pulumi.Input<String> modality,

  /// Preset option controlling parameters for speed-precision trade-off when querying for examples. If omitted, defaults to `PRECISE`.
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'modality': modality, 'query': query};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      modality: pulumi.decodeInput(map['modality'], pulumi.decodeString),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
    );
  }
}
