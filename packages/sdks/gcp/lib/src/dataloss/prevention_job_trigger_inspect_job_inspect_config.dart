// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_job_trigger_inspect_job_inspect_config_custom_info_type.dart';
import 'prevention_job_trigger_inspect_job_inspect_config_info_type.dart';
import 'prevention_job_trigger_inspect_job_inspect_config_limits.dart';
import 'prevention_job_trigger_inspect_job_inspect_config_rule_set.dart';

class const PreventionJobTriggerInspectJobInspectConfig({
  /// Custom info types to be used. See https://cloud.google.com/dlp/docs/creating-custom-infotypes to learn more.
  /// Structure is documented below.
  final pulumi.Input<
    List<PreventionJobTriggerInspectJobInspectConfigCustomInfoType>?
  >?
  customInfoTypes,

  /// When true, excludes type information of the findings.
  final pulumi.Input<bool?>? excludeInfoTypes,

  /// When true, a contextual quote from the data that triggered a finding is included in the response.
  final pulumi.Input<bool?>? includeQuote,

  /// Restricts what infoTypes to look for. The values must correspond to InfoType values returned by infoTypes.list
  /// or listed at https://cloud.google.com/dlp/docs/infotypes-reference.
  /// When no InfoTypes or CustomInfoTypes are specified in a request, the system may automatically choose what detectors to run.
  /// By default this may be all types, but may change over time as detectors are updated.
  /// Structure is documented below.
  final pulumi.Input<
    List<PreventionJobTriggerInspectJobInspectConfigInfoType>?
  >?
  infoTypes,

  /// Configuration to control the number of findings returned.
  /// Structure is documented below.
  final pulumi.Input<PreventionJobTriggerInspectJobInspectConfigLimits?>?
  limits,

  /// Only returns findings equal or above this threshold. See https://cloud.google.com/dlp/docs/likelihood for more info
  /// Default value is `POSSIBLE`.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  final pulumi.Input<String?>? minLikelihood,

  /// Set of rules to apply to the findings for this InspectConfig. Exclusion rules, contained in the set are executed in the end,
  /// other rules are executed in the order they are specified for each info type.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionJobTriggerInspectJobInspectConfigRuleSet>?>?
  ruleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionJobTriggerInspectJobInspectConfigCustomInfoType>,
            List<Map<String, dynamic>>
          >(
            customInfoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobInspectConfigCustomInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': ?excludeInfoTypes,
      'includeQuote': ?includeQuote,
      'infoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionJobTriggerInspectJobInspectConfigInfoType>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobInspectConfigInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionJobTriggerInspectJobInspectConfigLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'minLikelihood': ?minLikelihood,
      'ruleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionJobTriggerInspectJobInspectConfigRuleSet>,
            List<Map<String, dynamic>>
          >(
            ruleSets,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionJobTriggerInspectJobInspectConfigRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customInfoTypes: pulumi.decodeOptionalInput(
        map['customInfoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobInspectConfigCustomInfoType.fromMap,
        ),
      ),
      excludeInfoTypes: pulumi.decodeOptionalInput(
        map['excludeInfoTypes'],
        pulumi.decodeBool,
      ),
      includeQuote: pulumi.decodeOptionalInput(
        map['includeQuote'],
        pulumi.decodeBool,
      ),
      infoTypes: pulumi.decodeOptionalInput(
        map['infoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobInspectConfigInfoType.fromMap,
        ),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        PreventionJobTriggerInspectJobInspectConfigLimits.fromMap,
      ),
      minLikelihood: pulumi.decodeOptionalInput(
        map['minLikelihood'],
        pulumi.decodeString,
      ),
      ruleSets: pulumi.decodeOptionalInput(
        map['ruleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionJobTriggerInspectJobInspectConfigRuleSet.fromMap,
        ),
      ),
    );
  }
}
