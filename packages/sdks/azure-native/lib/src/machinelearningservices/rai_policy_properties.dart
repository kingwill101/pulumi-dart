// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_blocklist_config.dart';
import 'rai_policy_content_filter.dart';

/// Azure OpenAI Content Filters properties.
class const RaiPolicyProperties({
  /// Name of the base Content Filters.
  final pulumi.Input<String?>? basePolicyName,
  final pulumi.Input<List<RaiBlocklistConfig>?>? completionBlocklists,
  final pulumi.Input<List<RaiPolicyContentFilter>?>? contentFilters,

  /// Content Filters mode.
  final pulumi.Input<dynamic>? mode,
  final pulumi.Input<List<RaiBlocklistConfig>?>? promptBlocklists,

  /// Content Filters policy type.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicyName': ?basePolicyName,
      'completionBlocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiBlocklistConfig>,
            List<Map<String, dynamic>>
          >(
            completionBlocklists,
            (value) =>
                pulumi.Input.encodeList<
                  RaiBlocklistConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contentFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiPolicyContentFilter>,
            List<Map<String, dynamic>>
          >(
            contentFilters,
            (value) =>
                pulumi.Input.encodeList<
                  RaiPolicyContentFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
      'promptBlocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiBlocklistConfig>,
            List<Map<String, dynamic>>
          >(
            promptBlocklists,
            (value) =>
                pulumi.Input.encodeList<
                  RaiBlocklistConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePolicyName: pulumi.decodeOptionalInput(
        map['basePolicyName'],
        pulumi.decodeString,
      ),
      completionBlocklists: pulumi.decodeOptionalInput(
        map['completionBlocklists'],
        (value) => pulumi.decodeObjectList(value, RaiBlocklistConfig.fromMap),
      ),
      contentFilters: pulumi.decodeOptionalInput(
        map['contentFilters'],
        (value) =>
            pulumi.decodeObjectList(value, RaiPolicyContentFilter.fromMap),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      promptBlocklists: pulumi.decodeOptionalInput(
        map['promptBlocklists'],
        (value) => pulumi.decodeObjectList(value, RaiBlocklistConfig.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
