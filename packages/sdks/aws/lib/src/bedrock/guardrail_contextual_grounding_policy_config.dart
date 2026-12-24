// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_contextual_grounding_policy_config_filters_config.dart';

class const GuardrailContextualGroundingPolicyConfig({
  /// One or more blocks defining contextual grounding filter configs. See `contextual_grounding_policy_config.filters_config` Block for more information.
  final pulumi.Input<
    List<GuardrailContextualGroundingPolicyConfigFiltersConfig>?
  >?
  filtersConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filtersConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailContextualGroundingPolicyConfigFiltersConfig>,
            List<Map<String, dynamic>>
          >(
            filtersConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailContextualGroundingPolicyConfigFiltersConfig,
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
          GuardrailContextualGroundingPolicyConfigFiltersConfig.fromMap,
        ),
      ),
    );
  }
}
