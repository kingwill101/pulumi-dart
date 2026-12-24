// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_truncation_config_sliding_window.dart';
import 'agentcore_harness_truncation_config_summarization.dart';

class const AgentcoreHarnessTruncationConfig({
  /// Sliding window truncation configuration. See `slidingWindow` Block below.
  required final pulumi.Input<
    List<AgentcoreHarnessTruncationConfigSlidingWindow>
  >
  slidingWindows,

  /// Summarization truncation configuration. See `summarization` Block below.
  required final pulumi.Input<
    List<AgentcoreHarnessTruncationConfigSummarization>
  >
  summarizations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'slidingWindows':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessTruncationConfigSlidingWindow>,
            List<Map<String, dynamic>>
          >(
            slidingWindows,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessTruncationConfigSlidingWindow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'summarizations':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessTruncationConfigSummarization>,
            List<Map<String, dynamic>>
          >(
            summarizations,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessTruncationConfigSummarization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      slidingWindows: pulumi.decodeInput(
        map['slidingWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessTruncationConfigSlidingWindow.fromMap,
        ),
      ),
      summarizations: pulumi.decodeInput(
        map['summarizations'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessTruncationConfigSummarization.fromMap,
        ),
      ),
    );
  }
}
