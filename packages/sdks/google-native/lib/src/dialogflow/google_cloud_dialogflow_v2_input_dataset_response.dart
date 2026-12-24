// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// InputDataset used to create model or do evaluation. NextID:5
class const GoogleCloudDialogflowV2InputDatasetResponse({
  /// ConversationDataset resource name. Format: `projects//locations//conversationDatasets/`
  required final pulumi.Input<String> dataset,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dataset': dataset};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
    );
  }
}
