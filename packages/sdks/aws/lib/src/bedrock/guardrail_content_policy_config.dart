// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_content_policy_config_filters_config.dart';
import 'guardrail_content_policy_config_tier_config.dart';

class const GuardrailContentPolicyConfig({
  /// Set of content filter configs in content policy. See `content_policy_config.filters_config` Block for more information.
  final pulumi.Input<List<GuardrailContentPolicyConfigFiltersConfig>?>?
  filtersConfigs,

  /// Configuration block for the content policy tier. See `content_policy_config.tier_config` Block for more information.
  final pulumi.Input<List<GuardrailContentPolicyConfigTierConfig>?>?
  tierConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filtersConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailContentPolicyConfigFiltersConfig>,
            List<Map<String, dynamic>>
          >(
            filtersConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailContentPolicyConfigFiltersConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tierConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailContentPolicyConfigTierConfig>,
            List<Map<String, dynamic>>
          >(
            tierConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailContentPolicyConfigTierConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filtersConfigs: pulumi.decodeOptionalInput(
        map['filtersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailContentPolicyConfigFiltersConfig.fromMap,
        ),
      ),
      tierConfigs: pulumi.decodeOptionalInput(
        map['tierConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailContentPolicyConfigTierConfig.fromMap,
        ),
      ),
    );
  }
}
