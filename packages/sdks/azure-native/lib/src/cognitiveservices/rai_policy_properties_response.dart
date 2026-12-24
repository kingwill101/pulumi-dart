// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_blocklist_config_response.dart';
import 'rai_policy_content_filter_response.dart';

/// Azure OpenAI Content Filters properties.
class const RaiPolicyPropertiesResponse({
  /// Name of Rai policy.
  final pulumi.Input<String?>? basePolicyName,

  /// The list of Content Filters.
  final pulumi.Input<List<RaiPolicyContentFilterResponse>?>? contentFilters,

  /// The list of custom Blocklist.
  final pulumi.Input<List<CustomBlocklistConfigResponse>?>? customBlocklists,

  /// Rai policy mode. The enum value mapping is as below: Default = 0, Deferred=1, Blocking=2, Asynchronous_filter =3. Please use 'Asynchronous_filter' after 2025-06-01. It is the same as 'Deferred' in previous version.
  final pulumi.Input<String?>? mode,

  /// Content Filters policy type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicyName': ?basePolicyName,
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
      'customBlocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomBlocklistConfigResponse>,
            List<Map<String, dynamic>>
          >(
            customBlocklists,
            (value) =>
                pulumi.Input.encodeList<
                  CustomBlocklistConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePolicyName: pulumi.decodeOptionalInput(
        map['basePolicyName'],
        pulumi.decodeString,
      ),
      contentFilters: pulumi.decodeOptionalInput(
        map['contentFilters'],
        (value) => pulumi.decodeObjectList(
          value,
          RaiPolicyContentFilterResponse.fromMap,
        ),
      ),
      customBlocklists: pulumi.decodeOptionalInput(
        map['customBlocklists'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomBlocklistConfigResponse.fromMap,
        ),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
