// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rai_blocklist_config_response.dart';
import 'rai_policy_content_filter_response.dart';

/// Azure OpenAI Content Filters properties.
class const RaiPolicyPropertiesResponse({
  /// Name of the base Content Filters.
  final pulumi.Input<String?>? basePolicyName,
  final pulumi.Input<List<RaiBlocklistConfigResponse>?>? completionBlocklists,
  final pulumi.Input<List<RaiPolicyContentFilterResponse>?>? contentFilters,

  /// Content Filters mode.
  final pulumi.Input<String?>? mode,
  final pulumi.Input<List<RaiBlocklistConfigResponse>?>? promptBlocklists,

  /// Content Filters policy type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicyName': ?basePolicyName,
      'completionBlocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiBlocklistConfigResponse>,
            List<Map<String, dynamic>>
          >(
            completionBlocklists,
            (value) =>
                pulumi.Input.encodeList<
                  RaiBlocklistConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contentFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiPolicyContentFilterResponse>,
            List<Map<String, dynamic>>
          >(
            contentFilters,
            (value) =>
                pulumi.Input.encodeList<
                  RaiPolicyContentFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
      'promptBlocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiBlocklistConfigResponse>,
            List<Map<String, dynamic>>
          >(
            promptBlocklists,
            (value) =>
                pulumi.Input.encodeList<
                  RaiBlocklistConfigResponse,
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
        (value) =>
            pulumi.decodeObjectList(value, RaiBlocklistConfigResponse.fromMap),
      ),
      contentFilters: pulumi.decodeOptionalInput(
        map['contentFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          RaiPolicyContentFilterResponse.fromMap,
        ),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      promptBlocklists: pulumi.decodeOptionalInput(
        map['promptBlocklists'],
        (value) =>
            pulumi.decodeObjectList(value, RaiBlocklistConfigResponse.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
