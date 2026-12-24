// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Evaluation metrics when retrieving `n` smart replies with the model.
class const GoogleCloudDialogflowV2SmartReplyMetricsTopNMetricsResponse({
  /// Number of retrieved smart replies. For example, when `n` is 3, this evaluation contains metrics for when Dialogflow retrieves 3 smart replies with the model.
  required final pulumi.Input<int> n,

  /// Defined as `number of queries whose top n smart replies have at least one similar (token match similarity above the defined threshold) reply as the real reply` divided by `number of queries with at least one smart reply`. Value ranges from 0.0 to 1.0 inclusive.
  required final pulumi.Input<double> recall,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'n': n, 'recall': recall};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      n: pulumi.decodeInput(map['n'], pulumi.decodeInt),
      recall: pulumi.decodeInput(map['recall'], pulumi.decodeNumber),
    );
  }
}
