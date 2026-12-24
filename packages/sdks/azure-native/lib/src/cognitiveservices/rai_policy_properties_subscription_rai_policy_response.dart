// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_blocklist_config_response.dart';
import 'rai_policy_content_filter_subscription_rai_policy_response.dart';
import 'safety_provider_config_response.dart';

/// Azure OpenAI Content Filters properties.
class const RaiPolicyPropertiesSubscriptionRaiPolicyResponse({
  /// Name of Rai policy.
  final pulumi.Input<String?>? basePolicyName,

  /// The list of Content Filters.
  final pulumi.Input<
    List<RaiPolicyContentFilterSubscriptionRaiPolicyResponse>?
  >?
  contentFilters,

  /// The list of custom Blocklist.
  final pulumi.Input<List<CustomBlocklistConfigResponse>?>? customBlocklists,

  /// Rai policy mode. The enum value mapping is as below: Default = 0, Deferred=1, Blocking=2, Asynchronous_filter =3. Please use 'Asynchronous_filter' after 2025-06-01. It is the same as 'Deferred' in previous version.
  final pulumi.Input<String?>? mode,

  /// The list of Safety Providers.
  final pulumi.Input<List<SafetyProviderConfigResponse>?>? safetyProviders,

  /// Content Filters policy type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicyName': ?basePolicyName,
      'contentFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RaiPolicyContentFilterSubscriptionRaiPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            contentFilters,
            (value) =>
                pulumi.Input.encodeList<
                  RaiPolicyContentFilterSubscriptionRaiPolicyResponse,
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
      'safetyProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<SafetyProviderConfigResponse>,
            List<Map<String, dynamic>>
          >(
            safetyProviders,
            (value) =>
                pulumi.Input.encodeList<
                  SafetyProviderConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
          RaiPolicyContentFilterSubscriptionRaiPolicyResponse.fromMap,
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
      safetyProviders: pulumi.decodeOptionalInput(
        map['safetyProviders'],
        (value) => pulumi.decodeObjectList(
          value,
          SafetyProviderConfigResponse.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
