// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Metadata for article suggestion models.
class const GoogleCloudDialogflowV2ArticleSuggestionModelMetadataResponse({
  /// Optional. Type of the article suggestion model. If not provided, model_type is used.
  required final pulumi.Input<String> trainingModelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'trainingModelType': trainingModelType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingModelType: pulumi.decodeInput(
        map['trainingModelType'],
        pulumi.decodeString,
      ),
    );
  }
}
