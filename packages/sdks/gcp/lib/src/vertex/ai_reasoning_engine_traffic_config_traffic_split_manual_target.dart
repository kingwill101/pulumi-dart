// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiReasoningEngineTrafficConfigTrafficSplitManualTarget({
  /// Required. Specifies percent of the traffic to this Runtime Revision.
  required final pulumi.Input<int> percent,

  /// Required. The Runtime Revision name to which to send this portion of traffic. Accepts revision IDs, short names (e.g. `rev-1`), or keywords such as `LATEST` and `PREVIOUS`. Note: Keywords like `LATEST` and `PREVIOUS` resolve at apply time to the concrete underlying revision ID and remain pinned until `trafficConfig` is updated in Terraform.
  required final pulumi.Input<String> runtimeRevisionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percent': percent,
      'runtimeRevisionName': runtimeRevisionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
      runtimeRevisionName: pulumi.decodeInput(
        map['runtimeRevisionName'],
        pulumi.decodeString,
      ),
    );
  }
}
