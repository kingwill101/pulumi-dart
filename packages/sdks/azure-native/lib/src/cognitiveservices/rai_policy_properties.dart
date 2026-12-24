// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_blocklist_config.dart';
import 'rai_policy_content_filter.dart';
import 'safety_provider_config.dart';

/// Azure OpenAI Content Filters properties.
class const RaiPolicyProperties({
  /// Name of Rai policy.
  final pulumi.Input<String?>? basePolicyName,

  /// The list of Content Filters.
  final pulumi.Input<List<RaiPolicyContentFilter>?>? contentFilters,

  /// The list of custom Blocklist.
  final pulumi.Input<List<CustomBlocklistConfig>?>? customBlocklists,

  /// Rai policy mode. The enum value mapping is as below: Default = 0, Deferred=1, Blocking=2, Asynchronous_filter =3. Please use 'Asynchronous_filter' after 2025-06-01. It is the same as 'Deferred' in previous version.
  final pulumi.Input<dynamic>? mode,

  /// The list of Safety Providers.
  final pulumi.Input<List<SafetyProviderConfig>?>? safetyProviders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicyName': ?basePolicyName,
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
      'customBlocklists':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomBlocklistConfig>,
            List<Map<String, dynamic>>
          >(
            customBlocklists,
            (value) =>
                pulumi.Input.encodeList<
                  CustomBlocklistConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': ?mode,
      'safetyProviders':
          ?pulumi.Input.mapOptionalInputValue<
            List<SafetyProviderConfig>,
            List<Map<String, dynamic>>
          >(
            safetyProviders,
            (value) =>
                pulumi.Input.encodeList<
                  SafetyProviderConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        (value) =>
            pulumi.decodeObjectList(value, RaiPolicyContentFilter.fromMap),
      ),
      customBlocklists: pulumi.decodeOptionalInput(
        map['customBlocklists'],
        (value) =>
            pulumi.decodeObjectList(value, CustomBlocklistConfig.fromMap),
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      safetyProviders: pulumi.decodeOptionalInput(
        map['safetyProviders'],
        (value) => pulumi.decodeObjectList(value, SafetyProviderConfig.fromMap),
      ),
    );
  }
}
