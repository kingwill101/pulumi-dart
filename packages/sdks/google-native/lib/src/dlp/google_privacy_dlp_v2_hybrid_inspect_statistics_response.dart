// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Statistics related to processing hybrid inspect requests.
class const GooglePrivacyDlpV2HybridInspectStatisticsResponse({
  /// The number of hybrid inspection requests aborted because the job ran out of quota or was ended before they could be processed.
  required final pulumi.Input<String> abortedCount,

  /// The number of hybrid requests currently being processed. Only populated when called via method `getDlpJob`. A burst of traffic may cause hybrid inspect requests to be enqueued. Processing will take place as quickly as possible, but resource limitations may impact how long a request is enqueued for.
  required final pulumi.Input<String> pendingCount,

  /// The number of hybrid inspection requests processed within this job.
  required final pulumi.Input<String> processedCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'abortedCount': abortedCount,
      'pendingCount': pendingCount,
      'processedCount': processedCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      abortedCount: pulumi.decodeInput(
        map['abortedCount'],
        pulumi.decodeString,
      ),
      pendingCount: pulumi.decodeInput(
        map['pendingCount'],
        pulumi.decodeString,
      ),
      processedCount: pulumi.decodeInput(
        map['processedCount'],
        pulumi.decodeString,
      ),
    );
  }
}
