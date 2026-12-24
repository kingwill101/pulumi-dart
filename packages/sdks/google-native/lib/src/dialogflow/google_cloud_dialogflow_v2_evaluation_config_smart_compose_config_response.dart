// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Smart compose specific configuration for evaluation job.
class const GoogleCloudDialogflowV2EvaluationConfigSmartComposeConfigResponse({
  /// The allowlist document resource name. Format: `projects//knowledgeBases//documents/`. Only used for smart compose model.
  required final pulumi.Input<String> allowlistDocument,

  /// The model to be evaluated can return multiple results with confidence score on each query. These results will be sorted by the descending order of the scores and we only keep the first max_result_count results as the final results to evaluate.
  required final pulumi.Input<int> maxResultCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowlistDocument': allowlistDocument,
      'maxResultCount': maxResultCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowlistDocument: pulumi.decodeInput(
        map['allowlistDocument'],
        pulumi.decodeString,
      ),
      maxResultCount: pulumi.decodeInput(
        map['maxResultCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
