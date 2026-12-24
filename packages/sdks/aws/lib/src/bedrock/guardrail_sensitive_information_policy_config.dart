// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guardrail_sensitive_information_policy_config_pii_entities_config.dart';
import 'guardrail_sensitive_information_policy_config_regexes_config.dart';

class const GuardrailSensitiveInformationPolicyConfig({
  /// List of entities. See `piiEntitiesConfig` Block for more information.
  final pulumi.Input<
    List<GuardrailSensitiveInformationPolicyConfigPiiEntitiesConfig>?
  >?
  piiEntitiesConfigs,

  /// List of regex. See `regexesConfig` Block for more information.
  final pulumi.Input<
    List<GuardrailSensitiveInformationPolicyConfigRegexesConfig>?
  >?
  regexesConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'piiEntitiesConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailSensitiveInformationPolicyConfigPiiEntitiesConfig>,
            List<Map<String, dynamic>>
          >(
            piiEntitiesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailSensitiveInformationPolicyConfigPiiEntitiesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'regexesConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GuardrailSensitiveInformationPolicyConfigRegexesConfig>,
            List<Map<String, dynamic>>
          >(
            regexesConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GuardrailSensitiveInformationPolicyConfigRegexesConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      piiEntitiesConfigs: pulumi.decodeOptionalInput(
        map['piiEntitiesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailSensitiveInformationPolicyConfigPiiEntitiesConfig.fromMap,
        ),
      ),
      regexesConfigs: pulumi.decodeOptionalInput(
        map['regexesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GuardrailSensitiveInformationPolicyConfigRegexesConfig.fromMap,
        ),
      ),
    );
  }
}
