// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_inspect_template_inspect_config_custom_info_type_dictionary.dart';
import 'prevention_inspect_template_inspect_config_custom_info_type_info_type.dart';
import 'prevention_inspect_template_inspect_config_custom_info_type_metadata_key_value_expression.dart';
import 'prevention_inspect_template_inspect_config_custom_info_type_regex.dart';
import 'prevention_inspect_template_inspect_config_custom_info_type_sensitivity_score.dart';
import 'prevention_inspect_template_inspect_config_custom_info_type_stored_type.dart';

class const PreventionInspectTemplateInspectConfigCustomInfoType({
  /// Dictionary which defines the rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigCustomInfoTypeDictionary?
  >?
  dictionary,

  /// If set to EXCLUSION_TYPE_EXCLUDE this infoType will not cause a finding to be returned. It still can be used for rules matching.
  /// Possible values are: `EXCLUSION_TYPE_EXCLUDE`.
  final pulumi.Input<String?>? exclusionType,

  /// CustomInfoType can either be a new infoType, or an extension of built-in infoType, when the name matches one of existing
  /// infoTypes and that infoType is specified in `infoTypes` field. Specifying the latter adds findings to the
  /// one detected by the system. If built-in info type is not specified in `infoTypes` list then the name is
  /// treated as a custom info type.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionInspectTemplateInspectConfigCustomInfoTypeInfoType
  >
  infoType,

  /// Likelihood to return for this CustomInfoType. This base value can be altered by a detection rule if the finding meets the criteria
  /// specified by the rule.
  /// Default value is `VERY_LIKELY`.
  /// Possible values are: `VERY_UNLIKELY`, `UNLIKELY`, `POSSIBLE`, `LIKELY`, `VERY_LIKELY`.
  final pulumi.Input<String?>? likelihood,

  /// Configuration for a custom infoType that detects key-value pairs in the metadata matching the specified regular expressions.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigCustomInfoTypeMetadataKeyValueExpression?
  >?
  metadataKeyValueExpression,

  /// Regular expression which defines the rule.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigCustomInfoTypeRegex?
  >?
  regex,

  /// Optional custom sensitivity for this InfoType. This only applies to data profiling.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigCustomInfoTypeSensitivityScore?
  >?
  sensitivityScore,

  /// A reference to a StoredInfoType to use with scanning.
  /// Structure is documented below.
  final pulumi.Input<
    PreventionInspectTemplateInspectConfigCustomInfoTypeStoredType?
  >?
  storedType,

  /// Message for detecting output from deidentification transformations that support reversing.
  final pulumi.Input<Map<String, dynamic>?>? surrogateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dictionary':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigCustomInfoTypeDictionary,
            Map<String, dynamic>
          >(dictionary, (value) => value.toMap()),
      'exclusionType': ?exclusionType,
      'infoType':
          pulumi.Input.mapInputValue<
            PreventionInspectTemplateInspectConfigCustomInfoTypeInfoType,
            Map<String, dynamic>
          >(infoType, (value) => value.toMap()),
      'likelihood': ?likelihood,
      'metadataKeyValueExpression':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigCustomInfoTypeMetadataKeyValueExpression,
            Map<String, dynamic>
          >(metadataKeyValueExpression, (value) => value.toMap()),
      'regex':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigCustomInfoTypeRegex,
            Map<String, dynamic>
          >(regex, (value) => value.toMap()),
      'sensitivityScore':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigCustomInfoTypeSensitivityScore,
            Map<String, dynamic>
          >(sensitivityScore, (value) => value.toMap()),
      'storedType':
          ?pulumi.Input.mapOptionalInputValue<
            PreventionInspectTemplateInspectConfigCustomInfoTypeStoredType,
            Map<String, dynamic>
          >(storedType, (value) => value.toMap()),
      'surrogateType': ?surrogateType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dictionary: pulumi.decodeOptionalObjectInput(
        map['dictionary'],
        PreventionInspectTemplateInspectConfigCustomInfoTypeDictionary.fromMap,
      ),
      exclusionType: pulumi.decodeOptionalInput(
        map['exclusionType'],
        pulumi.decodeString,
      ),
      infoType: pulumi.decodeObjectInput(
        map['infoType'],
        PreventionInspectTemplateInspectConfigCustomInfoTypeInfoType.fromMap,
      ),
      likelihood: pulumi.decodeOptionalInput(
        map['likelihood'],
        pulumi.decodeString,
      ),
      metadataKeyValueExpression: pulumi.decodeOptionalObjectInput(
        map['metadataKeyValueExpression'],
        PreventionInspectTemplateInspectConfigCustomInfoTypeMetadataKeyValueExpression
            .fromMap,
      ),
      regex: pulumi.decodeOptionalObjectInput(
        map['regex'],
        PreventionInspectTemplateInspectConfigCustomInfoTypeRegex.fromMap,
      ),
      sensitivityScore: pulumi.decodeOptionalObjectInput(
        map['sensitivityScore'],
        PreventionInspectTemplateInspectConfigCustomInfoTypeSensitivityScore
            .fromMap,
      ),
      storedType: pulumi.decodeOptionalObjectInput(
        map['storedType'],
        PreventionInspectTemplateInspectConfigCustomInfoTypeStoredType.fromMap,
      ),
      surrogateType: pulumi.decodeOptionalInput(
        map['surrogateType'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
