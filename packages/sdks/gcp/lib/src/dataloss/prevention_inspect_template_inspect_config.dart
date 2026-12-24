// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_inspect_template_inspect_config_custom_info_type.dart';
import 'prevention_inspect_template_inspect_config_info_type.dart';
import 'prevention_inspect_template_inspect_config_limits.dart';
import 'prevention_inspect_template_inspect_config_min_likelihood_per_info_type.dart';
import 'prevention_inspect_template_inspect_config_rule_set.dart';

class const PreventionInspectTemplateInspectConfig({
  /// List of options defining data content to scan. If empty, text, images, and other content will be included.
  /// Each value may be one of: `CONTENT_TEXT`, `CONTENT_IMAGE`.
  final pulumi.Input<List<String>?>? contentOptions,

  /// Custom info types to be used. See https://cloud.google.com/dlp/docs/creating-custom-infotypes to learn more.
  /// Structure is documented below.
  final pulumi.Input<
    List<PreventionInspectTemplateInspectConfigCustomInfoType>?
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
  final pulumi.Input<List<PreventionInspectTemplateInspectConfigInfoType>?>?
  infoTypes,

  /// Configuration to control the number of findings returned.
  /// Structure is documented below.
  final pulumi.Input<PreventionInspectTemplateInspectConfigLimits?>? limits,

  /// Only returns findings equal or above this threshold. See https://cloud.google.com/dlp/docs/likelihood for more info
  /// Default value is `POSSIBLE`.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  final pulumi.Input<String?>? minLikelihood,

  /// Minimum likelihood per infotype. For each infotype, a user can specify a minimum likelihood.
  /// The system only returns a finding if its likelihood is above this threshold. If this field
  /// is not set, the system uses the InspectConfig min_likelihood.
  /// Structure is documented below.
  final pulumi.Input<
    List<PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoType>?
  >?
  minLikelihoodPerInfoTypes,

  /// Set of rules to apply to the findings for this InspectConfig. Exclusion rules, contained in the set are executed in the end,
  /// other rules are executed in the order they are specified for each info type.
  /// Structure is documented below.
  final pulumi.Input<List<PreventionInspectTemplateInspectConfigRuleSet>?>?
  ruleSets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentOptions': ?contentOptions,
      'customInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionInspectTemplateInspectConfigCustomInfoType>,
            List<Map<String, dynamic>>
          >(
            customInfoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionInspectTemplateInspectConfigCustomInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'excludeInfoTypes': ?excludeInfoTypes,
      'includeQuote': ?includeQuote,
      'infoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionInspectTemplateInspectConfigInfoType>,
            List<Map<String, dynamic>>
          >(
            infoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionInspectTemplateInspectConfigInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'minLikelihood': ?minLikelihood,
      'minLikelihoodPerInfoTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoType
            >,
            List<Map<String, dynamic>>
          >(
            minLikelihoodPerInfoTypes,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleSets':
          ?pulumi.Input.mapOptionalInputValue<
            List<PreventionInspectTemplateInspectConfigRuleSet>,
            List<Map<String, dynamic>>
          >(
            ruleSets,
            (value) =>
                pulumi.Input.encodeList<
                  PreventionInspectTemplateInspectConfigRuleSet,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentOptions: pulumi.decodeOptionalInput(
        map['contentOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      customInfoTypes: pulumi.decodeOptionalInput(
        map['customInfoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionInspectTemplateInspectConfigCustomInfoType.fromMap,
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
          PreventionInspectTemplateInspectConfigInfoType.fromMap,
        ),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        PreventionInspectTemplateInspectConfigLimits.fromMap,
      ),
      minLikelihood: pulumi.decodeOptionalInput(
        map['minLikelihood'],
        pulumi.decodeString,
      ),
      minLikelihoodPerInfoTypes: pulumi.decodeOptionalInput(
        map['minLikelihoodPerInfoTypes'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionInspectTemplateInspectConfigMinLikelihoodPerInfoType
              .fromMap,
        ),
      ),
      ruleSets: pulumi.decodeOptionalInput(
        map['ruleSets'],
        (value) => pulumi.decodeObjectList(
          value,
          PreventionInspectTemplateInspectConfigRuleSet.fromMap,
        ),
      ),
    );
  }
}
