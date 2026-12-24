// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_harness_truncation_config.dart';

class const AgentcoreHarnessTruncation({
  /// Strategy-specific configuration. See `truncation.config` Block below.
  required final pulumi.Input<List<AgentcoreHarnessTruncationConfig>> configs,

  /// Truncation strategy. Valid values: `slidingWindow`, `summarization`, `none`.
  required final pulumi.Input<String> strategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs':
          pulumi.Input.mapInputValue<
            List<AgentcoreHarnessTruncationConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreHarnessTruncationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'strategy': strategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeInput(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreHarnessTruncationConfig.fromMap,
        ),
      ),
      strategy: pulumi.decodeInput(map['strategy'], pulumi.decodeString),
    );
  }
}
