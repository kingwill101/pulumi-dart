// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_traffic_config_traffic_split_manual.dart';

class const AiReasoningEngineTrafficConfig({
  /// Optional. Traffic distribution configuration, where all traffic is sent to the
  /// latest Runtime Revision.
  final pulumi.Input<Map<String, dynamic>?>? trafficSplitAlwaysLatest,

  /// Optional. Manual traffic distribution configuration, where the user specifies the
  /// Runtime Revision IDs and the percentage of traffic to send to each.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineTrafficConfigTrafficSplitManual?>?
  trafficSplitManual,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'trafficSplitAlwaysLatest': ?trafficSplitAlwaysLatest,
      'trafficSplitManual':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineTrafficConfigTrafficSplitManual,
            Map<String, dynamic>
          >(trafficSplitManual, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trafficSplitAlwaysLatest: pulumi.decodeOptionalInput(
        map['trafficSplitAlwaysLatest'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      trafficSplitManual: pulumi.decodeOptionalObjectInput(
        map['trafficSplitManual'],
        AiReasoningEngineTrafficConfigTrafficSplitManual.fromMap,
      ),
    );
  }
}
